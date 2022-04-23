From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxd: fix qemu
Date: Sat, 23 Apr 2022 01:51:21 +0000
Message-ID: <119656.rc856754769@nixpkgs.nixlore.dev>
In-Reply-To: <119656.patch.441f87f2eda9@nixpkgs.nixlore.dev>
References: <119656@nixpkgs.nixlore.dev> <119656.patch.441f87f2eda9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119656#discussion_r856754769
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/lxd/default.nix b/pkgs/tools/admin/lxd/default.nix
> @@ -30,6 +31,12 @@ buildGoPackage rec {
>    postPatch = ''
>      substituteInPlace shared/usbid/load.go \
>        --replace "/usr/share/misc/usb.ids" "${hwdata}/share/hwdata/usb.ids"
> +    # Nuke from orbit.

Hilarious! Sure it helps?

```nix
# Substitute paths
```
