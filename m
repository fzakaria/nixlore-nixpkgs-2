From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paperless-ngx: 1.6.0 -> 1.7.1
Date: Mon, 30 May 2022 07:28:14 +0000
Message-ID: <170781.c1140800246@nixpkgs.nixlore.dev>
In-Reply-To: <170781@nixpkgs.nixlore.dev>
References: <170781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170781#issuecomment-1140800246
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 170781` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

3 packages built:

- paperless-ngx
- python310Packages.pdf2image
- python39Packages.pdf2image

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

paperless-ngx:

got build log for '/nix/store/bw9qcrlawfpd1q64l3lzmhaxirqwj78s-paperless-ngx-1.7.1' from 'daemon'
When evaluating attribute ‘paperless-ngx’:
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/applications/office/paperless-ngx/default.nix:3:3:
```
  |
3 | , fetchpatch
  |   ^
```
