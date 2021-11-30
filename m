From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cdesktopenv: fix build on upcoming binutils-2.36
Date: Tue, 30 Nov 2021 17:19:27 +0000
Message-ID: <146750.rc759499109@nixpkgs.nixlore.dev>
In-Reply-To: <146750.patch.a1fb44669733@nixpkgs.nixlore.dev>
References: <146750@nixpkgs.nixlore.dev> <146750.patch.a1fb44669733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146750#discussion_r759499109
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cdesktopenv/default.nix b/pkgs/desktops/cdesktopenv/default.nix
> @@ -27,6 +29,13 @@ in stdenv.mkDerivation rec {
>    patches = [
>      ./2.3.2.patch
>      ./0001-all-remove-deprecated-sys_errlist-and-replace-with-A.patch
> +
> +    (fetchpatch {
> +      name ="binutils-2.36.patch";

```suggestion
      name = "binutils-2.36.patch";
```
