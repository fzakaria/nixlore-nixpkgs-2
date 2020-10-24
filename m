From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] blugon: fix build on darwin
Date: Sat, 24 Oct 2020 10:36:48 +0000
Message-ID: <101523.rc511386948@nixpkgs.nixlore.dev>
In-Reply-To: <101523.patch.b7ce38c360c7@nixpkgs.nixlore.dev>
References: <101523@nixpkgs.nixlore.dev> <101523.patch.b7ce38c360c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101523#discussion_r511386948
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blugon/default.nix b/pkgs/applications/misc/blugon/default.nix
> @@ -13,6 +13,12 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ python3 libX11 libXrandr ];
>  
> +  # Remove at next release

```suggestion
  # Remove with 1.12.2 release
```
or 1.13?
