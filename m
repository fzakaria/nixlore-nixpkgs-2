From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qtbase depends on gdb via valgrind
Date: Thu, 29 Dec 2022 15:22:45 +0000
Message-ID: <208246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208246
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

https://github.com/NixOS/nixpkgs/blob/f4d8e06c43ef51db63e934b732f6032afec3af03/pkgs/development/libraries/qt-6/modules/qtbase.nix#L143

This means nearly all qt6 packages depend on gdb which is 641M on its own.

Why is that the case? I can't imagine needing Valgrind for "production" qt6 builds but I have no knowledge in this domain. 

cc @milahu @NixOS/qt-kde

---
GitHub: https://github.com/NixOS/nixpkgs/issues/208246
