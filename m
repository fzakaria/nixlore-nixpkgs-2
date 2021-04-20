From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.deezer-python: init at 2.2.2
Date: Tue, 20 Apr 2021 18:05:01 +0000
Message-ID: <119892.rc616922125@nixpkgs.nixlore.dev>
In-Reply-To: <119892.rc616879969@nixpkgs.nixlore.dev>
References: <119892@nixpkgs.nixlore.dev> <119892.rc616879969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119892#discussion_r616922125
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deezer-python/default.nix b/pkgs/development/python-modules/deezer-python/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  disabled = !isPy3k;
> +
> +  propagatedBuildInputs = [ requests tornado ];
> +
> +  meta = with lib; {
> +    description = "A friendly Python wrapper around the Deezer API";
> +    inherit (src.meta) homepage;

Can you actually start to give a reason for your change requests some day? Especially if they're optionated and style related.
