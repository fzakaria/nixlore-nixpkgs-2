From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mksquashfs uses $HOME
Date: Mon, 16 Aug 2021 14:04:16 +0000
Message-ID: <134327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134327
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A [change](https://github.com/plougher/squashfs-tools/commit/2fb4a46aa36ec80ee90195cdc5f3b7f2bb7efe6e) to mksquashfs uses $HOME for a recovery file, causing failure in a Nix sandbox. Derivations should update to use `--no-recovery`.

- [ ] pkgs/build-support/snap/make-snap.nix
- [ ] nixos/lib/make-squashfs.nix
- [ ] others?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/134327
