From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant: Add matter support
Date: Sat, 14 Jan 2023 01:57:47 +0000
Message-ID: <210297.rc1070193544@nixpkgs.nixlore.dev>
In-Reply-To: <210297.rc1070071315@nixpkgs.nixlore.dev>
References: <210297@nixpkgs.nixlore.dev> <210297.rc1070071315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210297#discussion_r1070193544
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-matter-server/default.nix b/pkgs/development/python-modules/python-matter-server/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  passthru.optional-dependencies = {
> +    server = [
> +      home-assistant-chip-core
> +    ];
> +  };
> +
> +  checkInputs = [
> +    pytest

Remove it and give it a try.
