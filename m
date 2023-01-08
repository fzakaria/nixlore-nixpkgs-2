From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] python3.pkgs.hypothesis: build offline documentation
Date: Sun, 08 Jan 2023 14:00:47 +0000
Message-ID: <209696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209696
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to build documentation for one package, but rabbit hole was
quite deep. Summary of commits:

- python3.pkgs.hypothesis: build offline documentation
- python3.pkgs.sphinx-codeautolink: init at 0.12.1
- python3.pkgs.sphinx-hoverxref: init at 1.3.0
- python3.pkgs.sphinx-jquery: init at 3.0.0
- python3.pkgs.sphinx-notfound-page: init at 0.8.3
- python3.pkgs.sphinx-prompt: init at 1.5.0
- python3.pkgs.sphinx-tabs: init at 3.4.1
- python3.pkgs.sphinx-version-warning: init at unstable-2019-08-10

###### Description of changes

Add `sphinxHook` into `python3.pkgs.hypothesis` derivation and package
new dependencies as necessary.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/209696
base-commit: 3f305fab725e14a7ee079441616c989168ad0970
