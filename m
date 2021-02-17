From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] refind: 0.12.0 -> 0.13.0
Date: Wed, 17 Feb 2021 01:08:03 +0000
Message-ID: <113328.rc577250967@nixpkgs.nixlore.dev>
In-Reply-To: <113328.patch.a68097f579d2@nixpkgs.nixlore.dev>
References: <113328@nixpkgs.nixlore.dev> <113328.patch.a68097f579d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113328#discussion_r577250967
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/bootloaders/refind/default.nix b/pkgs/tools/bootloaders/refind/default.nix
> @@ -14,17 +14,17 @@ in
> [...]
>  stdenv.mkDerivation rec {
>    pname = "refind";
> -  version = "0.12.0";
> +  version = "0.13.0";
>    srcName = "refind-src-${version}";
>  
>    src = fetchurl {
>      url = "mirror://sourceforge/project/refind/${version}/${srcName}.tar.gz";

```suggestion
    url = "mirror://sourceforge/project/refind/${version}/${srcName}.tar.gz";
```
```suggestion
    url = "mirror://sourceforge/project/refind/${version}/refind-src-${version}".tar.gz";
```
