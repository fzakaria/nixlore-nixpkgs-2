From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: fix darwin build
Date: Mon, 22 Mar 2021 20:05:48 +0000
Message-ID: <117266.c804358076@nixpkgs.nixlore.dev>
In-Reply-To: <117266@nixpkgs.nixlore.dev>
References: <117266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117266#issuecomment-804358076
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 117266` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

19 packages marked as broken and skipped:

- almanah
- alpine-make-vm-image
- bedup
- btrbk
- cloud-init
- cloud-utils
- dockle
- fwanalyzer
- gnome-recipes
- gnome3.nautilus-python
- malcontent-ui
- mate.mate-utils
- multibootusb
- passExtensions.pass-tomb
- python38Packages.bedup
- python39Packages.bedup
- qemu_xen
- qemu_xen_4_10
- udiskie

  2 packages failed to build and already failed to build on hydra master:

- diffoscope: log was empty
- e2fsprogs: plain log <https://termbin.com/yyd5>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/a60188c430dd968dba74b6367d591013/raw/index.html>

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

e2fsprogs:

warning: EvalError
Cannot evaluate attribute ‘e2fsprogs’ in ‘/nix/store/0shm63vnr42khjk1ghp0g80m4aa3bhl6-nixpkgs’.
