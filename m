From: "meierw" <meierw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pulumi: 3.49.0 -> 3.50.2
Date: Tue, 03 Jan 2023 12:59:59 +0000
Message-ID: <208870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208870
X-GitHub-Login: meierw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Upgraded `pulumi` from 3.49.0 to 3.50.2

Surprisingly `sdkVendorHash` did not change for this new version. `pulumi-language-nodejs` and `pulumi-language-python` built fine.

Not to be confused with https://github.com/NixOS/nixpkgs/pull/207179 . `pulumi-bin` is a different package.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - with the tests inherited from pulumi repo, which run during build
- [x] Tested compilation of all pulumiPackages that depend on this change
- [x] Tested basic functionality of all binary files in `./result/bin/`, by calling the built binaries
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/208870
base-commit: 6ae49bc1077fae05b9ab2fae63e2cbb3047b9ff4
