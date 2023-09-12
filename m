From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] maintainers/scripts/remove-old-aliases: Drop `pkgs.` prefix
Date: Tue, 12 Sep 2023 11:47:48 +0000
Message-ID: <254731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254731
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Changed the `remove-old-aliases.py` maintainer script, to remove the (extraneous) `pkgs.`
prefix from aliases where it was present in the alias' definition.

This addresses cases such as [this](https://github.com/NixOS/nixpkgs/pull/254418#discussion_r1322076574).


## Things done

- [x] Tested basic functionality by running the script, checked it fixed the issue I encountered.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).
- [x] Ran the `mypy` typechecker on it

---
GitHub: https://github.com/NixOS/nixpkgs/pull/254731
base-commit: bf39054f8666a98196671269351e42db7e0db6bc
