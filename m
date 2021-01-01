From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpegthumbnailer: enable generation of thumbnailer file
Date: Fri, 01 Jan 2021 02:20:21 +0000
Message-ID: <107632.c753242145@nixpkgs.nixlore.dev>
In-Reply-To: <107632@nixpkgs.nixlore.dev>
References: <107632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107632#issuecomment-753242145
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review. If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 107632` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

4 packages built:

- ffmpegthumbnailer
- geeqie
- spaceFM
- xfce.tumbler

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

ffmpegthumbnailer.log:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/ffmpegthumbnailer/default.nix:31:5:
```
   |
31 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

xfce.tumbler.log:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near lib/attrsets.nix:344:7:
```
    |
344 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
