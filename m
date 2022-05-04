From: "luispedro" <luispedro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Static bioinformatics packages: samtools, megahit, prodigal, and bwa
Date: Wed, 04 May 2022 00:48:19 +0000
Message-ID: <171469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171469
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

None of these changes should have any effect on standard builds, but they enable static building 

- Built on platform(s)
  - [x] x86_64-linux


```bash
for pkg in megahit samtools bwa ; do
  nix-build . -A pkgsCross.musl64.pkgsStatic.${pkg}
done
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/171469
base-commit: ccb9c0e53779ec8995d22b26cbc792ad13f8d503
