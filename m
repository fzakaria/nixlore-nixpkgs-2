From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cie-middleware-linux: init at 1.4.3.3
Date: Sat, 15 Oct 2022 10:07:51 +0000
Message-ID: <196112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196112
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

PKCS#11 module and application for interfacing with the italian identity card[1].

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- Tested
  - [x] Signing a generic file (CAdES): works
  - [x] Signing a PDF (PAdES): [doesn't work](https://github.com/M0Rf30/cie-middleware-linux/issues/21)
  - [x] Verifying a signature: works
  - [x] Authenticating using the PKCS#11 module in Firefox: works
- [x] Tested compilation of all packages that depend on this change (none, obviously)
- [x] Tested basic functionality of all binary files
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

[1]: https://www.cartaidentita.interno.gov.it/en/home/

---
GitHub: https://github.com/NixOS/nixpkgs/pull/196112
base-commit: 6fa94e7ea706caffd31f545504aaf13448fbbd52
