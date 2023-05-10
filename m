From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minimal-bootstrap.gnumake: init at 4.4.1
Date: Wed, 10 May 2023 12:39:52 +0000
Message-ID: <231019.rc1189850299@nixpkgs.nixlore.dev>
In-Reply-To: <231019.patch.575171d619d0@nixpkgs.nixlore.dev>
References: <231019@nixpkgs.nixlore.dev> <231019.patch.575171d619d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231019#discussion_r1189850299
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnupatch/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnupatch/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +let
> +  pname = "gnupatch";
> +  # 2.6.x and later use features not implemented in mes-libc (eg. quotearg.h)
> +  version = "2.5.9";
> +
> +  src = fetchurl {
> +    url = "mirror://gnu/patch/patch-${version}.tar.gz";
> +    sha256 = "12nv7jx3gxfp50y11nxzlnmqqrpicjggw6pcsq0wyavkkm3cddgc";

```suggestion
    hash = "sha256-7LXGRp1zK88B1uwa/p5k8WaMq6W/2xA8KNf1N7o824o=
```
nit
