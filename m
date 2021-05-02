From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: add option to load wireless regulatory database as firmware
Date: Sun, 02 May 2021 19:45:53 +0000
Message-ID: <121530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121530
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

use it when networkmanager or wpa_supplicant is enabled.

fixes #57053
fixes "Direct firmware load for regulatory.db failed with error -2" in dmesg

Note that all kernels on unstable are newer that 4.15, which is required
for this to work.

Tested on 20.09 by booting and checking for the error message.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121530
base-commit: 77efb5b850c6234326ea2ef8e041935f202a1e88
