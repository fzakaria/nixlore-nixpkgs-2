From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python wrapper bash script does quadratic string append
Date: Mon, 08 Nov 2021 22:54:02 +0000
Message-ID: <145131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145131
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar to other quadratic shell behaviour that massively slowed down package builds: #27609

https://github.com/NixOS/nixpkgs/blob/25e6a0ad62ee9bba99bbc7d9dee174d265cf91fc/pkgs/development/interpreters/python/setup-hook.sh#L7-L10

It would make sense to make this non-quadratic.

CC @FRidh, and @orivej who fixed it for #27609 in e.g. commit 4964b104b946e889587407e27fa11f9412e24c8b

---
GitHub: https://github.com/NixOS/nixpkgs/issues/145131
