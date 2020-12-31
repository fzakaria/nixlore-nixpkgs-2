From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] falcon: 2013-09-19 -> unstable-2018-10-23
Date: Thu, 31 Dec 2020 19:27:48 +0000
Message-ID: <108040.c753032266@nixpkgs.nixlore.dev>
In-Reply-To: <108040@nixpkgs.nixlore.dev>
References: <108040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108040#issuecomment-753032266
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review. If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108040` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- falcon

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

falcon.log:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/interpreters/falcon/default.nix:19:5:
```
   |
19 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
