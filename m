From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] cinnamon.nemo-with-extensions: init
Date: Mon, 19 Dec 2022 11:42:34 +0000
Message-ID: <206847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206847
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This PR adds initial support for nemo extensions. Also adds a regular extension (`nemo-fileroller`), a python extension loader (`nemo-python`) and a python extension (`folder-color-switcher`).

I assume other extensions are basically a matter of fixing FHS paths and hardcoding gsettings, to make this PR easier to review let's do that later™

Closes https://github.com/NixOS/nixpkgs/issues/78327

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/206847
base-commit: cc620a6e594ba1527227f158ee964c8eb607308e
