From: "jgonyea" <jgonyea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: GameConqueror
Date: Sat, 14 Jan 2023 03:27:59 +0000
Message-ID: <107650.c1382649334@nixpkgs.nixlore.dev>
In-Reply-To: <107650@nixpkgs.nixlore.dev>
References: <107650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107650#issuecomment-1382649334
X-GitHub-Login: jgonyea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whenever I try to build and then run gameconquerer, I keep getting:
```
Traceback (most recent call last):
  File "/nix/store/64ffx4937mw9506x7myfa534ixdy11bd-scanmem-0.17/share/gameconqueror/GameConqueror.py", line 34, in <module>
    import gi
ModuleNotFoundError: No module named 'gi'
```
I'm very new to nixpkgs, so any pointers to help make this work would be welcome.

https://github.com/jgonyea/nixpkgs/blob/feature-scanmem/pkgs/tools/games/gameconqueror/default.nix
