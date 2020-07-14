From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Simplify font PR review
Date: Tue, 14 Jul 2020 11:57:44 +0000
Message-ID: <93108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93108
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have done a review of a font update PR by **building it locally** and **previewing the font**. (https://github.com/NixOS/nixpkgs/pull/93028#pullrequestreview-447965877)

We can automate that by:

- [x] Create font test script which builds the package and creates a preview image
- [x] Create font function like buildGoModule which runs the test script by default
- [ ] make sure nixpkgs-review runs the test
- [ ] let nixpkgs-update add images (first 3) from test output to PR

Then a reviewer just has to look at the PR if the font is rendered. When any error happens, it will not render and automated test fail.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93108
