From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: 1.1.1i -> 1.1.1j
Date: Thu, 18 Feb 2021 08:35:30 +0000
Message-ID: <113528.c781169495@nixpkgs.nixlore.dev>
In-Reply-To: <113528@nixpkgs.nixlore.dev>
References: <113528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113528#issuecomment-781169495
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113528` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and are new build failure:

- home-assistant: log https://termbin.com/w43g <https://termbin.com/w43g>

2 packages built:

- curlFull
- openssl

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

openssl:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/openssl/default.nix:153:7:
```
    |
153 |       ./1.0.2/nix-ssl-cert-file.patch
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/openssl/default.nix:155:7:
```
    |
155 |       (if stdenv.hostPlatform.isDarwin
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/openssl/default.nix:166:7:
```
    |
166 |       ./1.1/nix-ssl-cert-file.patch
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/openssl/default.nix:168:7:
```
    |
168 |       (if stdenv.hostPlatform.isDarwin
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
