From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [nixos-unstable/nixos-unstable-small] Amazon EC2 disk image size calculation incorrectly underestimates required size
Date: Fri, 23 Apr 2021 23:16:42 +0000
Message-ID: <120473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120473
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixos-unstable and nixos-unstable-small channels are currently blocked because the "auto" disk image size calculation underestimates the required space in certain situations. This causes the disk to be sized to small for its contents when building the Amazon EC2 image.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/120473
