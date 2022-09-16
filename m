From: "polachok" <polachok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] neovide: fix build on darwin
Date: Fri, 16 Sep 2022 21:18:48 +0000
Message-ID: <191561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191561
X-GitHub-Login: polachok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Add necessary dependencies to fix build on darwin

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)

ping @ck3d

---
GitHub: https://github.com/NixOS/nixpkgs/pull/191561
base-commit: 9921c621ed25f7a2c64a7e3a95101e9ef7e8a4e6
