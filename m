From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uasm: fix compilation on darwin; _7zz: cross-compilation fixes
Date: Tue, 19 Apr 2022 13:58:33 +0000
Message-ID: <169232.rc853111739@nixpkgs.nixlore.dev>
In-Reply-To: <169232.rc852960854@nixpkgs.nixlore.dev>
References: <169232@nixpkgs.nixlore.dev> <169232.rc852960854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169232#discussion_r853111739
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/uasm/default.nix b/pkgs/development/compilers/uasm/default.nix
> @@ -14,9 +20,23 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-CIbHPKJa60SyJeFgF1Tux7RfJZBChhUVXR7HGa+gCtQ=";
>    };
>  
> +  patches = lib.optionals stdenv.isDarwin [

> Sure. If this happens we fix it when it happens.

Sure but most likely it will only be discovered X days/months later which puts unnecessary extra maintenance work onto us.



> Anyway, I will try to avoid doing this in the future (even if I don't like applying random patches unless strictly necessary).

That would be great!
