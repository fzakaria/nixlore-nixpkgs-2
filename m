From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] libreoffice: add update script and 7.2.5 -> 7.3.3
Date: Wed, 25 May 2022 19:19:46 +0000
Message-ID: <174578.rc882031873@nixpkgs.nixlore.dev>
In-Reply-To: <174578.rc882012342@nixpkgs.nixlore.dev>
References: <174578@nixpkgs.nixlore.dev> <174578.rc882012342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174578#discussion_r882031873
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27754,7 +27754,7 @@ with pkgs;
>    };
>  
>    libreoffice = if stdenv.isDarwin
> -    then callPackage ../applications/office/libreoffice/darwin.nix {}
> +    then callPackage ../applications/office/libreoffice/darwin/darwin.nix {}

@SuperSandro2000 This only works if we rename `darwin.nix` -> `default.nix`. Did you mean that?
