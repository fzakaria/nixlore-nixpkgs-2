From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/networkd: default DHCP network improvements
Date: Fri, 17 Jun 2022 17:55:14 +0000
Message-ID: <178046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178046
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When `systemd.network.wait-online.anyInterface` is enabled, `RequiredForOnline` really means "sufficient for online", so enable it.

Also add `IPv6PrivacyExtensions=kernel` to default networks as is done for normal interfaces. Maybe this could go in `genericNetwork`, but I don't know if it makes sense for bridges, bonds etc. and I don't want to break anything.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/178046
base-commit: e7f161a3e89c74f3a9c6302795cd7bbc67f12a84
