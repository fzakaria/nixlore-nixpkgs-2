From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/systemd: add namespaced (templated) journald sockets and service
Date: Wed, 24 Mar 2021 14:55:00 +0000
Message-ID: <117476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117476
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cf. https://www.freedesktop.org/software/systemd/man/systemd-journald.service.html#Journal%20Namespaces

they could be included by users through `systemd.additionalUpstreamSystemUnits` but I don't see any reason not to include them be default.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/117476
base-commit: be70c9c9fe1a0083b7957b0045b4d4386b8dc78b
