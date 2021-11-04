From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkgsMusl.redis: enable systemd support
Date: Thu, 04 Nov 2021 08:42:40 +0000
Message-ID: <144587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144587
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We previously weren't able to build systemd for Musl, but now we can!  (But not statically.)  So there's no longer any reason to have systemd support in Redis disabled by default for pkgsMusl.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/144587
base-commit: 524db8975e84e2965a6b59623083f48f89905d50
