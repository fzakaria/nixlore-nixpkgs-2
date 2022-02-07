From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3.pkgs.mailman is not a Python module
Date: Mon, 07 Feb 2022 01:48:32 +0000
Message-ID: <158424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158424
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python3.pkgs.mailman` is not a Python module and `python310.pkgs.mailman` actually uses Python 3.9!???
It can also not be added to `python3Packages` with the correct Python version cause it overrides sqlalchemy.
Thus mailman and the packages depending on it need to be removed from `python-packages.nix`.
cc @mweinelt @jonringer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158424
