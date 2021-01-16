From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: add lua support
Date: Sat, 16 Jan 2021 17:51:42 +0000
Message-ID: <109551.rc558982273@nixpkgs.nixlore.dev>
In-Reply-To: <109551.rc558965145@nixpkgs.nixlore.dev>
References: <109551@nixpkgs.nixlore.dev> <109551.rc558965145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109551#discussion_r558982273
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17639,7 +17639,9 @@ in
>  
>    dodgy = with python3Packages; toPythonApplication dodgy;
>  
> -  dovecot = callPackage ../servers/mail/dovecot { };
> +  dovecot = callPackage ../servers/mail/dovecot {
> +    lua = lua5_4;

Maybe we should update the default lua version.
