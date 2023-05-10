From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] koreader: 2022.08 -> 2023.04
Date: Wed, 10 May 2023 18:05:03 +0000
Message-ID: <230938.rc1190244390@nixpkgs.nixlore.dev>
In-Reply-To: <230938.rc1189068184@nixpkgs.nixlore.dev>
References: <230938@nixpkgs.nixlore.dev> <230938.rc1189068184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230938#discussion_r1190244390
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
> @@ -37,16 +46,19 @@ in stdenv.mkDerivation rec {
>    dontBuild = true;
>  
>    installPhase = ''
> +    # like ln -s but checks that the pointee exists

We can't fix that with some clever find filter?
