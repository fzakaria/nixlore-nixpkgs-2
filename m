From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] chromium: use absolute path for `dlopen()` gtk libraries
Date: Sat, 31 Jul 2021 00:56:58 +0000
Message-ID: <132183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132183
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With minimal Window Manager (IceWM,...) `chromium` crashes in `CHECK(!check || library)` trying to load gtk libraries

---
GitHub: https://github.com/NixOS/nixpkgs/pull/132183
base-commit: 6463828755b6a03f6af7e549216bef837b03b3e1
