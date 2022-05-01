From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Why is GRUB enabled by default?
Date: Sun, 01 May 2022 12:52:40 +0000
Message-ID: <171133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171133
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just an odd thing I noticed, I'm not sure this should be ideally the case.
I feel it may be a good thing to generate by default by ``nixos-generate-config`` per-platform (x86, standard desktop/laptop) but having it on by default seems somewhat unnecessary.
We support several different platforms, some of which don't need or use GRUB, or the user may want to use another bootloader instead.
Having GRUB enabled by default also means the user has to explicitly disable GRUB if the user doesn't want to use it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171133
