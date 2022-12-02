From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openssl: clean up configure script decision
Date: Fri, 02 Dec 2022 19:37:22 +0000
Message-ID: <204165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204165
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This also fixes the build for big-endian MIPS systems.


###### Things done

- [x] Checked that none of the example systems as cross-built are affected (derivation remains the same)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/204165
base-commit: c2c6c25981df4288a2a989ecb3ff85c21eb2488f
