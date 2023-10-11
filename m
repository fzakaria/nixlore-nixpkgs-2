From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marvin: 23.4.0 -> 23.12.0
Date: Wed, 11 Oct 2023 04:38:02 +0000
Message-ID: <260341.rc1354049307@nixpkgs.nixlore.dev>
In-Reply-To: <260341.patch.bc0e786a549b@nixpkgs.nixlore.dev>
References: <260341@nixpkgs.nixlore.dev> <260341.patch.bc0e786a549b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260341#discussion_r1354049307
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/marvin/default.nix b/pkgs/applications/science/chemistry/marvin/default.nix
> @@ -4,12 +4,12 @@ with lib;
> [...]
> -  version = "23.4.0";
> +  version = "23.12.0";
>  
>    src = fetchurl {
>      name = "marvin-${version}.deb";
>      url = "http://dl.chemaxon.com/marvin/${version}/marvin_linux_${versions.majorMinor version}.deb";
> -    sha256 = "sha256-+jzGcuAcbXOwsyAL+Hr9Fas2vO2S8ZKSaZeCf/bnl7A=";
> +    sha256 = "sha256-5ycOteXcdgZaeDl3WQ95H2lD0OnnobCbmnVlfYwVdeI=";

non-blocking
```suggestion
    hash = "sha256-5ycOteXcdgZaeDl3WQ95H2lD0OnnobCbmnVlfYwVdeI=";
```
