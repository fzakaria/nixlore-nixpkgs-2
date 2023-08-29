From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pythonPackages.debianbts: init at 4.0.1
Date: Tue, 29 Aug 2023 16:48:11 +0000
Message-ID: <252173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252173
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

- packaged `debianbts` v4.0.1
- packaged `pysimplesoap` v1.16.2
  dependency of `debianbts`
  had to pull in Debian's patches: upstream is broken for Py3, and unresponsive
  also had to write an additional, near-trivial patch

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/252173
base-commit: ba29c65bfb5b97e2f6dad4f73f315305ff01f781
