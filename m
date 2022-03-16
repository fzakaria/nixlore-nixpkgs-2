From: "jpathy" <jpathy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixos greTunnels support for ip6gre
Date: Wed, 16 Mar 2022 04:59:42 +0000
Message-ID: <164359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164359
X-GitHub-Login: jpathy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
NixOS `networking.greTunnels` doesn't support ip6gre* tunnels.

### Additional context

greTunnels should allow both `ip6gre` and `ip6gretap` for `type` in https://github.com/NixOS/nixpkgs/blob/73ad5f9e147c0d2a2061f1d4bd91e05078dc0b58/nixos/modules/tasks/network-interfaces.nix#L1061

I suggest adding `tun6` and `tap6` and converting that to `ip6gre`/`ip6gretap` in `apply` and the implementation should just work.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/164359
