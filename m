From: "ppentchev" <ppentchev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] Add some Python 3.x packages
Date: Sat, 22 Oct 2022 23:02:07 +0000
Message-ID: <197288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197288
X-GitHub-Login: ppentchev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Add some Python 3.x packages:
- `cfg_diag` 0.4.0 (https://github.com/storpool/python-cfg_diag) - easily build Python config dataclasses with a `.diag()` method that only outputs messages when requested (when the `verbose` flag is set)
- `trivver` 2.2.2 (https://gitlab.com/ppentchev/python-trivver) - compare package version strings
- `typedload` 2.19 (https://ltworf.github.io/typedload/) - load and dump data enforcing a scheme, e.g. load a dataclasses hierarchy from a JSON or TOML file
- `feature-check` 2.0.0 (https://devel.ringlet.net/misc/feature-check/) - query a program for supported features
- `utf8-locale` 1.0.0 (https://devel.ringlet.net/devel/utf8-locale/) - detect a UTF-8-capable locale to run child processes in
- `tox-delay` 0.1.3 (https://devel.ringlet.net/devel/tox-delay/) - run some Tox tests after others have completed

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
 [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/197288
base-commit: 80b81b2fc053acf268dd50175aafba0fb8c8bb68
