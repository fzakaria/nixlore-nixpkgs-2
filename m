From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bozohttpd: init
Date: Mon, 24 May 2021 01:55:34 +0000
Message-ID: <124210.rc637641807@nixpkgs.nixlore.dev>
In-Reply-To: <124210.patch.a75c0a7f8702@nixpkgs.nixlore.dev>
References: <124210@nixpkgs.nixlore.dev> <124210.patch.a75c0a7f8702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124210#discussion_r637641807
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/bozohttpd/default.nix b/pkgs/servers/http/bozohttpd/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +    sha512 = "b838498626ffb7f7e84f31611e0e99aaa3af64bd9376e1a13ec16313c182eebfd9ea2c2d03904497239af723bf34a3d2202dac1f2d3e55f9fd076f6d45ccfa33";
> +  };
> +
> +  # backport two unreleased commits to fix builds on non-netbsd platforms.
> +  patches = [
> +    # add missing `#include <stdint.h>`
> +    # https://freshbsd.org/netbsd/src/commit/qMGNoXfgeieZBVRC
> +    ./0001-include-stdint.h.patch

please fethpatch https://freshbsd.org/netbsd/src/commit/qMGNoXfgeieZBVRC/diff/raw
