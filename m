From: "revuwa" <revuwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zandronum update available & licensing question
Date: Tue, 11 Oct 2022 16:50:54 +0000
Message-ID: <195547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195547
X-GitHub-Login: revuwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: zandronum

current version: 3.0.1
desired version: [3.1](https://zandronum.com/tracker/changelog_page.php?project_id=1)

###### Notify maintainers

maintainers:
@Lassulus @MP2E

###### Note for maintainers

Please tag this issue in your PR.

###### Other notes

I wonder if the license ([unfree](https://github.com/NixOS/nixpkgs/commit/e5154f2ab2a2668f7441cd07abb86302d3d2fc16)) is really still correct? Because:

1. gzdoom has [changed it's license](https://github.com/NixOS/nixpkgs/commit/6c7b2081a793b2d988a609a478752bc40e477c93#diff-87058619d0e878c7f8629590e850efb05c3adafddc94a3bc7caa80f73f7f620eL46) away from unfree, and this refers to
2. the [zdoom license](https://zdoom.org/wiki/License) page, which has changed on April 17, 2017, and
3. zandronum itself has a closed issue: "[Non-free files and copyright issues in source archive](https://zandronum.com/tracker/view.php?id=3237)" which is tagged as "fixed in [Doomseeker] version 1.2".

It would be great if we could move away from unfree in zandronum, too; what do you think?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/195547
