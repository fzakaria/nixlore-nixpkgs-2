From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: iosevka-bin does not allow to install the term variant
Date: Tue, 03 Aug 2021 16:08:18 +0000
Message-ID: <132562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132562
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Though https://github.com/NixOS/nixpkgs/blob/master/pkgs/data/fonts/iosevka/variants.nix contains `sgr-iosevka-term`, trying to use it results in an error:

```
error: No such variant "sgr-iosevka-term" for package iosevka-bin.
       Valid variants are: aile, curly, curly-slab, etoile, slab, ss01, ss02, ss03, ss04, ss05, ss06, ss07, ss08, ss09, ss10, ss11, ss12, ss13, ss14, ss15, ss16, ss17, ss18.
```

@cstrahan

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132562
