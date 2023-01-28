From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_iosevka:_15.6.3_=E2=86=92_17.1.0?=
Date: Sat, 28 Jan 2023 23:26:56 +0000
Message-ID: <213243.c1407510533@nixpkgs.nixlore.dev>
In-Reply-To: <213243@nixpkgs.nixlore.dev>
References: <213243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213243#issuecomment-1407510533
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have three iosevka variants already. What does the one in `nodePackages` do?

```
27112:  iosevka = callPackage ../data/fonts/iosevka {};
27113:  iosevka-bin = callPackage ../data/fonts/iosevka/bin.nix {};
27114:  iosevka-comfy = recurseIntoAttrs (callPackages ../data/fonts/iosevka/comfy.nix {});
```
