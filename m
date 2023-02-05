From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python310Packages.gensim: mark broken
Date: Sun, 05 Feb 2023 13:46:47 +0000
Message-ID: <214753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214753
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* python310Packages.gensim: mark broken
  - ERROR: No matching distribution found for FuzzyTM>=0.4.0
    FuzzyTM does not **seem** to exist in nixpkgs.
  - Full logs: https://termbin.com/q7z7 
* python311Packages.gensim: mark broken
  - fatal error: longintrepr.h: No such file or directory
  - Full logs: https://termbin.com/aikm 

No attempt has been made to fix it. I'm reporting it's broken.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/214753
base-commit: 6de7b51edd2f868dc0eb05724ea148fd0efcb3a0
