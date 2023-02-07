From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] cryptodev: remove
Date: Tue, 07 Feb 2023 22:30:57 +0000
Message-ID: <215193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215193
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* cryptodev: remove
  cryptodev requires kernel version 4.9 which is deprecated, and is unmaintained by upstream.
* quictls: remove cryptodev
* openssl: remove cryptodev

Upstream: https://github.com/cryptodev-linux/cryptodev-linux

Note: I'm mostly removing this because nixpkgs-review is throwing on builds:
![image](https://user-images.githubusercontent.com/5861043/217381351-191fefac-6e60-4f2d-bd4f-3e90934624ff.png)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/215193
base-commit: 505dac8a8c82b3f8a839d566c1b57894db3029b6
