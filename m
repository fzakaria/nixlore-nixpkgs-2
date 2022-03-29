From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/unbound: implement resolveLocalQueries when not using resolvconf
Date: Tue, 29 Mar 2022 15:39:28 +0000
Message-ID: <166272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166272
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds localhost to `networking.nameservers` when resolvconf is disabled (for example when systemd-resolved is used).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/166272
base-commit: 9fdab9103d077289eeaa33f0a51f0730edd3f214
