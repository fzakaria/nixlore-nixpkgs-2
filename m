From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r2modman: init at 3.1.42
Date: Wed, 03 May 2023 23:35:03 +0000
Message-ID: <229551.rc1184400852@nixpkgs.nixlore.dev>
In-Reply-To: <229551.rc1184399884@nixpkgs.nixlore.dev>
References: <229551@nixpkgs.nixlore.dev> <229551.rc1184399884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229551#discussion_r1184400852
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/r2modman/default.nix b/pkgs/games/r2modman/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +, electron
> +}:
> +
> +let
> +  execName = "r2modman";
> +in
> +mkYarnPackage rec {
> +  name = "r2modman";

Nope, I had it backwards. #103997
