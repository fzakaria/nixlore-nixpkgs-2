From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: add 4.15 version
Date: Sun, 14 Nov 2021 17:04:43 +0000
Message-ID: <121513.rc748881777@nixpkgs.nixlore.dev>
In-Reply-To: <121513.patch.93437909af24@nixpkgs.nixlore.dev>
References: <121513@nixpkgs.nixlore.dev> <121513.patch.93437909af24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121513#discussion_r748881777
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/4.15.nix b/pkgs/applications/virtualization/xen/4.15.nix
> @@ -0,0 +1,181 @@
> +{ lib, callPackage, fetchurl, fetchpatch, fetchgit
> +, ocaml-ng
> +, withInternalQemu ? true
> +, withInternalTraditionalQemu ? true
> +, withInternalSeabios ? true
> +, withSeabios ? !withInternalSeabios, seabios ? null

```suggestion
, withSeabios ? !withInternalSeabios, seabios
```
