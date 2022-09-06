From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pyopencl: fix failing build
Date: Tue, 06 Sep 2022 20:43:26 +0000
Message-ID: <190055.c1238629906@nixpkgs.nixlore.dev>
In-Reply-To: <190055@nixpkgs.nixlore.dev>
References: <190055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190055#issuecomment-1238629906
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 190055` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- python310Packages.loo-py
- python39Packages.loo-py

  1 package failed to build and are new build failure:

- sasview: plain log <https://termbin.com/345v>

8 packages built:

- python310Packages.loopy
- python310Packages.pyopencl
- python310Packages.reikna
- python310Packages.sasmodels
- python39Packages.loopy
- python39Packages.pyopencl
- python39Packages.reikna
- python39Packages.sasmodels

---

sasview is failing because of numpy API removals
Should be fixed with https://github.com/SasView/sasview/pull/2178/files, but the fix is still unreleased :/
