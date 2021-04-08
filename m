From: "Lillecarl" <Lillecarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam / gtk+3 broken on master
Date: Thu, 08 Apr 2021 15:46:14 +0000
Message-ID: <118155.c815929629@nixpkgs.nixlore.dev>
In-Reply-To: <118155@nixpkgs.nixlore.dev>
References: <118155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118155#issuecomment-815929629
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unstable is indeed failing on me because of wine.

```
Summary of Failures:

26/31 tracker:data+slow / sparql                      FAIL             2.44s   killed by signal 5 SIGTRAP
------------------
error: builder for '/nix/store/rpaqyf426i2lv6q478kzfy2882cxgp30-tracker-3.0.3.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/biqlzpi9blxhqa270ppckdlz42visxbr-gtk+3-3.24.27.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fnip1p2y5h8prxy9p3a23j6vmc3vg2i2-wine-wow-6.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/j8jz5cwl95jb5cavsnnyfr0m9d0nqcib-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4ds55dzz905vgfxv6237yg6qyhngcqaf-nixos-system-shitbox-21.05pre281004.3d1a7716d7f.drv' failed to build
```
