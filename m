From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Conda is out of date
Date: Sun, 18 Apr 2021 22:29:54 +0000
Message-ID: <119832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119832
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: conda

current version: 4.6.14
desired version: 4.9.2

###### Notify maintainers

maintainers: @jluttine @bhipple

The current version in nixpkgs 4.6.14 is about 2 years old and has many issues that have been fixed since.

Tried upgrading it in https://github.com/mausch/nixpkgs/commit/e1a43684368c3fc4314e0834e4326fd9dfd5af38 .

However when I run `conda-install` I get:
`/home/mauricio/.conda/conda.exe: error while loading shared libraries: libz.so.1: cannot open shared object file: No such file or directory`

As you can see I tried adding zlib to the list of dependencies but still getting the same error.

Workaround: Use the current version and upgrade conda with conda itself: `conda install conda=4.9.2`

###### Note for maintainers

Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119832
