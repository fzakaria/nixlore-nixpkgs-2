From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging request: Argos translation data as Nix packages
Date: Wed, 23 Aug 2023 00:22:42 +0000
Message-ID: <250863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250863
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

`python3Packages.argostranslate` is an open-source offline translation library
written in Python.

It ships a handy command line tool for translating text.
But prior to using the program or the library,
one has to install language data (translation models)
through the `argospm` command.

It would be nicer to handle this through Nix as well,
similarly Aspell and Hunspell dictionaries which are packaged in Nixpkgs.

There is a JSON package index here:
<https://raw.githubusercontent.com/argosopentech/argospm-index/main/index.json>

The translation data directory can be set with the environment variable
`ARGOS_PACKAGES_DIR`.

So it might be feasible to make a wrapper package setting this path properly to
use Nix-packaged translation language models.

**Metadata**

* homepage URL: <https://www.argosopentech.com/argospm/index/>
* license: program is mit. Unsure for the data files
* platforms: all

---

CC: @misuzu (maintainer of `python3Packages.argostranslate`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/250863
