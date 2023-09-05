From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sudo-rs tracking issue
Date: Tue, 05 Sep 2023 16:44:06 +0000
Message-ID: <253465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253465
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# sudo-rs is coming to nixos

The roadmap
- [x] sudo-rs packaged (https://github.com/NixOS/nixpkgs/issues/252193)
- [x] sudo module adjusted to work with current sudo-rs (https://github.com/NixOS/nixpkgs/pull/253876)
- [x] all patches upstreamed
  - [x] skip self check when run as root (https://github.com/memorysafety/sudo-rs/pull/772)
- [ ] sudo-rs implements all features needed for basic nixos sudo config
  - [ ] $feature ($sudo-rs issue)
  - [x] SETENV/NOSETENV (https://github.com/memorysafety/sudo-rs/issues/760)
  - [x] https://github.com/memorysafety/sudo-rs/issues/61
  - [x] `--prompt`/`-p` is used by several tools, inculding `nixos-rebuild-ng` (https://github.com/trifectatechfoundation/sudo-rs/issues/842)
- [ ] sudo-rs and sudo have feature parity as far as nixpkgs is concerned

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253465
