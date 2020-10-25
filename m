From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whalebird: init at 4.3.1
Date: Sun, 25 Oct 2020 21:27:12 +0000
Message-ID: <101689.rc511650495@nixpkgs.nixlore.dev>
In-Reply-To: <101689.patch.c5b405851c32@nixpkgs.nixlore.dev>
References: <101689@nixpkgs.nixlore.dev> <101689.patch.c5b405851c32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101689#discussion_r511650495
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/whalebird/default.nix b/pkgs/applications/networking/whalebird/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +let
> +  pname = "whalebird";
> +  version = "4.2.3";
> +
> +  icon = fetchurl {
> +    url = "https://github.com/h3poteto/whalebird-desktop/blob/master/static/images/icon.png";
> +    sha256 = "1d95v1zl0iizfav5g7wp1m8dldi2p4dfg3nsr7nr43qcm2l44h5s";

```
copying path '/nix/store/3iggabd53y4j3hymwi8wbl828282lb8k-libav-11.12' from 'https://cache.nixos.org'...

trying https://github.com/h3poteto/whalebird-desktop/blob/master/static/images/icon.png
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
copying path '/nix/store/g5v8d14kyz5sbi5yxycfmrsrpnlkxh24-libdbusmenu-glib-16.04.0' from 'https://cache.nixos.org'...
100 83335    0 83335    0     0   217k      0 --:--:-- --:--:-- --:--:--  217k
hash mismatch in fixed-output derivation '/nix/store/zjdn5fd915vf7mbdbivgi1x9n6l2yhlx-icon.png':
  wanted: sha256:1d95v1zl0iizfav5g7wp1m8dldi2p4dfg3nsr7nr43qcm2l44h5s
  got:    sha256:0nj59bpzh8x8i438z1v5q5vwiqcqdxcmh2lbwi5wpzr11y8h73y8
copying path '/nix/store/gazv34zfz65ppkdv9zi29dgc11gvmdvr-libdbusmenu-gtk2-16.04.0' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/78gcak6qmidgmids71zpv3fk3p1a0fkr-whalebird.desktop.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ckvffjqmkqpm6ws5cwikh8r32wzvb6zx-whalebird.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ckvffjqmkqpm6ws5cwikh8r32wzvb6zx-whalebird.drv' failed
```
