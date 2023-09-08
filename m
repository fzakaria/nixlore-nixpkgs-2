From: "hansfbaier" <hansfbaier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python310Packages.fasm: init at 0.0.2.post100
Date: Fri, 08 Sep 2023 06:50:52 +0000
Message-ID: <251333.c1711166243@nixpkgs.nixlore.dev>
In-Reply-To: <251333@nixpkgs.nixlore.dev>
References: <251333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251333#issuecomment-1711166243
X-GitHub-Login: hansfbaier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabaff I probably built the wrong derivation:
I used in my local copy of nixpkgs:
```
$ nix repl
:lf .
:bl outputs.legacyPackages.i686-linux.fasm
```
But I probably  should have built something under `outputs.legacyPackages.i686-linux.python310Packages`.
The problem is, I can't find fasm there.
How would I build this package?
