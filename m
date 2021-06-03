From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mwprocapture: 1.2.4177 -> 1.3.0.4236
Date: Thu, 03 Jun 2021 15:54:01 +0000
Message-ID: <125110.rc644916518@nixpkgs.nixlore.dev>
In-Reply-To: <125110.patch.92d2a0ddeeb5@nixpkgs.nixlore.dev>
References: <125110@nixpkgs.nixlore.dev> <125110.patch.92d2a0ddeeb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125110#discussion_r644916518
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mwprocapture/default.nix b/pkgs/os-specific/linux/mwprocapture/default.nix
> @@ -14,15 +11,15 @@ let
> [...]
>  stdenv.mkDerivation rec {
> -  name = "mwprocapture-1.2.${version}-${kernel.version}";
> -  version = "4177";
> +  name = "mwprocapture-1.3.0.${version}-${kernel.version}";
> +  version = "4236";
>  
>    src = fetchurl {
>      url = "http://www.magewell.com/files/drivers/ProCaptureForLinux_${version}.tar.gz";

```suggestion
    url = "https://www.magewell.com/files/drivers/ProCaptureForLinux_${version}.tar.gz";
```
