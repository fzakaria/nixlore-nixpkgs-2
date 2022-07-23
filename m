From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enable udevSupport in SDL
Date: Sat, 23 Jul 2022 09:49:27 +0000
Message-ID: <182558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182558
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
SDL2 is being compiled with `udevSupport` set to false, and that causes problems with some controllers.

### Expected behavior
SDL links to udev so the programs work as they should

### Notify maintainers
@cpages

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182558
