From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cmake: 3.19.1 -> 3.19.2
Date: Fri, 25 Dec 2020 15:48:58 +0000
Message-ID: <107581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107581
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Should fix the build for a number of packages (e.g. gdcm and itk).

Apparently already encountered by @jonringer in https://github.com/awslabs/aws-checksums/pull/40

###### Things done

- [x] Checked that this fixes itk
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107581
base-commit: 09a970dcd2135b27c74e0d5709ed0cd49d8b723b
