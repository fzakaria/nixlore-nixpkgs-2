From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] dell-command-configure: init at 4.8.0-494
Date: Thu, 12 Oct 2023 15:55:27 +0000
Message-ID: <260715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260715
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds dell-command-configure utility.

Similar to https://github.com/NixOS/nixpkgs/pull/84926 but uses https://github.com/NixOS/patchelf/pull/459 to patch the binary to look for the configuration file in the derivation to avoid requiring a module with a one shot systemd service.

Closes https://github.com/RyanGibb/nixos/issues/1.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/260715
base-commit: 6c7a72e1a0ea5fad896e31d7afa4094aaef184f1
