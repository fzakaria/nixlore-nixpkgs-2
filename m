From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CrystFEL: init at 0.10.1
Date: Tue, 10 May 2022 15:19:43 +0000
Message-ID: <147486.rc869370954@nixpkgs.nixlore.dev>
In-Reply-To: <147486.patch.93332c27798a@nixpkgs.nixlore.dev>
References: <147486@nixpkgs.nixlore.dev> <147486.patch.93332c27798a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147486#discussion_r869370954
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/crystfel/default.nix b/pkgs/applications/science/physics/crystfel/default.nix
> @@ -11,15 +42,13 @@ let
>      src = fetchurl {
>        # Original mirror, now times out
>        # url = "ftp://ftp.ccp4.ac.uk/opensource/${pname}-${version}.tar.gz";
> -      url =
> -        "http://deb.debian.org/debian/pool/main/libc/${pname}/${pname}_${version}.orig.tar.gz";
> +      url = "http://deb.debian.org/debian/pool/main/libc/${pname}/${pname}_${version}.orig.tar.gz";

```suggestion
      url = "https://deb.debian.org/debian/pool/main/libc/${pname}/${pname}_${version}.orig.tar.gz";
```
