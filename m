From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pkgs/development: switch to fetchFromGitHub part 3
Date: Sun, 28 Nov 2021 14:11:51 +0000
Message-ID: <143870.rc757902759@nixpkgs.nixlore.dev>
In-Reply-To: <143870.patch.5a76214c5d22@nixpkgs.nixlore.dev>
References: <143870@nixpkgs.nixlore.dev> <143870.patch.5a76214c5d22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143870#discussion_r757902759
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/reactivedata/default.nix b/pkgs/development/ocaml-modules/reactivedata/default.nix
> @@ -8,9 +8,11 @@ stdenv.mkDerivation rec {
> [...]
> -  src = fetchurl {
> -    url = "https://github.com/ocsigen/reactiveData/archive/${version}.tar.gz";
> -    sha256 = "0jzagyp4zla28wykvcgqwd8df71ir0vb4s8akp02cfacd5v86sng";
> +  src = fetchFromGitHub {
> +    owner = "ocsigen";
> +    repo = "reactiveData";
> +    rev = version;
> +    sha256 = "sha256-z2qDdmlMOSbAnQppsjbIMRzXUOP4sT09R0LRT65/6ks=";

```suggestion
    sha256 = "sha256-YLkacIbjxZQ/ThgSxjTqviBYih6eW2GX5H7iybQDv1A=";
```
