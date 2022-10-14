From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/wg-quick: use nftables if enabled
Date: Fri, 14 Oct 2022 09:21:03 +0000
Message-ID: <195945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195945
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set `networking.firewall.package` to `nftables` if nftables is used, so that `wg-quick` can behave agnostically (it uses `nft` if present, otherwise falls back to `iptables`).

Tested with both iptables and nftables.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/195945
base-commit: ea415d1a38d7145f6b2be4cdf830a9b1d1b14826
