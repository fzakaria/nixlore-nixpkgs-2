From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tnat64: init at 0.05
Date: Tue, 04 May 2021 16:26:16 +0000
Message-ID: <121714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121714
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

It's an old software but it checks out.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested it works via `env LD_PRELOAD=$(nix-build -A tnat64 --no-out-link)/lib/tnat64/libtnat64.so nc <ip> <port>`
- [x] Tested execution of all binary files
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Note: careful with LD_PRELOAD: if your main glibc doesn't match the one in nixpkgs master, it will crash.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121714
base-commit: ca26ea50d66737922d0edfaaf07449576ece7f8c
