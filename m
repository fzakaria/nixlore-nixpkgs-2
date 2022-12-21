From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/installation-cd-minimal: disable `noXlibs`
Date: Wed, 21 Dec 2022 14:22:00 +0000
Message-ID: <207105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207105
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Causes a lot of uncached builds for a negligible decrease in size (822 → 821 MiB currently).

See https://github.com/NixOS/nixpkgs/pull/205318, I don't know if `noXlibs` makes sense in general for the minimal profile, but at least this seems uncontroversial.

(In fact, I think a general "minimal" profile does not make sense, precisely because of this kind of questions.)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/207105
base-commit: cd39b90b6f5c7333116c75b1cb9a132cf2d56714
