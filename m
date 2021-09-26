From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] eli: add missing tk build input
Date: Sun, 26 Sep 2021 20:13:21 +0000
Message-ID: <139566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139566
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before the change eli was failing to link against -ltk8.6:
  https://hydra.nixos.org/build/154304087

---
GitHub: https://github.com/NixOS/nixpkgs/pull/139566
base-commit: 76a4a78d099ce19221a1564fbb3b96315157c21d
