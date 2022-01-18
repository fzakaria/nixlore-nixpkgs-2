From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: fix darwin build
Date: Tue, 18 Jan 2022 12:10:38 +0000
Message-ID: <153412.c1015350908@nixpkgs.nixlore.dev>
In-Reply-To: <153412@nixpkgs.nixlore.dev>
References: <153412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153412#issuecomment-1015350908
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is broken on staging-next:
https://hydra.nixos.org/build/164647419
```
trying https://gitlab.gnome.org/GNOME/gtk/-/commit/0ac61443694b477c41fc246cb387ef86aba441de.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1723  100  1723    0     0   3218      0 --:--:-- --:--:-- --:--:--  3214
hash mismatch in fixed-output derivation '/nix/store/lz1d8bymwdfi2n3r6577p8ggbhxripcz-0ac61443694b477c41fc246cb387ef86aba441de.patch':
  wanted: sha256:1ya1likckhng96ragamvslvgnc1z235k5c6j9fcmw8iiw0szy93a
  got:    sha256:0v07lx5hqf9r26awwk0z61pkplgp324r8z9kqwwg70bzslhix8r9
```
cc #154708
