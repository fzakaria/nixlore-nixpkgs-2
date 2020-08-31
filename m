From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.git: is not broken
Date: Mon, 31 Aug 2020 02:50:46 +0000
Message-ID: <96720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96720
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should no longer be marked as broken. It may also be smart to apply the following:

```nix
(final.fetchpatch {
    url = "https://github.com/oscoin/hs-git/commit/296fcbfb63b56fce50e266d304848cc192b05bca.diff";
    sha256 = "vXi8dF7/q5IRfN1UOa24RlMbd6JjX8LGCjYYGR6neC0=";  
}
```

This fixes vincenthz/hs-git#15

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96720
