From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update linux-xanmod to 5.15.2-xanmod1-tt
Date: Sun, 14 Nov 2021 11:24:35 +0000
Message-ID: <145911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145911
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: linuxKernel.kernels.linux_xanmod

current version: 5.14.16
desired version: 5.15.2-xanmod1-tt

###### Notify maintainers

maintainers: @fortuneteller2k @lovesegfault
###### Note for maintainers
This package represents xanmod-cacule(xanmod + cacule cpu scheduler), but xanmod-cacule has been replaced by [xanmod-tt](https://github.com/xanmod/linux/releases/tag/5.15.1-xanmod1-tt), so this packages should point to it.
I also suggest using the correct versioning, so instead of using 5.15.2 we should use 5.15.2-xanmod1-tt considering that 5.15.2-xanmod2-tt could be released.
We could also change the name of this package to linux-xanmod-tt and maybe create another package called just linux-xanmod for the default [version](https://xanmod.org/).
Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/145911
