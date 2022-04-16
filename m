From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unscd: init at 0.53
Date: Sat, 16 Apr 2022 19:50:35 +0000
Message-ID: <124019.rc851665044@nixpkgs.nixlore.dev>
In-Reply-To: <124019.patch.410d75bcae65@nixpkgs.nixlore.dev>
References: <124019@nixpkgs.nixlore.dev> <124019.patch.410d75bcae65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124019#discussion_r851665044
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/unscd/default.nix b/pkgs/os-specific/linux/unscd/default.nix
> @@ -0,0 +1,76 @@
> +{ fetchurl, fetchpatch, stdenv, systemd, lib }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "unscd";
> +  version = "0.54";
> +
> +  src = fetchurl {
> +    url = "https://busybox.net/~vda/${pname}/nscd-${version}.c";

```suggestion
    url = "https://busybox.net/~vda/unscd/nscd-${version}.c";
```
easily copyable links are very nice.
