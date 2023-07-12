From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.yangson: 1.4.16 -> 1.4.17
Date: Wed, 12 Jul 2023 01:27:47 +0000
Message-ID: <242897.rc1260453571@nixpkgs.nixlore.dev>
In-Reply-To: <242897.patch.3eb4b5167b37@nixpkgs.nixlore.dev>
References: <242897@nixpkgs.nixlore.dev> <242897.patch.3eb4b5167b37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242897#discussion_r1260453571
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yangson/default.nix b/pkgs/development/python-modules/yangson/default.nix
> @@ -2,25 +2,27 @@
> [...]
>  
>    nativeBuildInputs = [
>      setuptools-scm
>    ];
>  
>    propagatedBuildInputs = [
> +    elementpath
>      pyxb

Isn't the pyxb dependency dropped?
