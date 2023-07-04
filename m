From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/direnv: init
Date: Tue, 04 Jul 2023 17:17:08 +0000
Message-ID: <241528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241528
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #192667

###### Description of changes
There really should be a simple direnv module and #192667 has become quite stale
So I took most of the criticisms and applied them along with a few bits of my own

I would like to make an option to conditionally load based on being in a nix shell, 
but alas i couldn't get `fish` to work correctly

###### Things done
- [x] Tested the module

---
GitHub: https://github.com/NixOS/nixpkgs/pull/241528
base-commit: 8f6236baec5d103e00044a38cacfb0f3364bddf6
