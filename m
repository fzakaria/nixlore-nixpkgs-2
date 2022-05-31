From: "ptman" <ptman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cloudflared: isn't broken after all
Date: Tue, 31 May 2022 13:32:29 +0000
Message-ID: <175606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175606
X-GitHub-Login: ptman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

mark cloudflared not broken
was marked in https://github.com/NixOS/nixpkgs/pull/173671

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

https://hydra.nixos.org/build/177962726/ failed during tests. Rebuilt, tests ran fine on both arm64 and amd64 host.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/175606
base-commit: 346b98c22b6eafa236a47744a87bce1fb2ad5148
