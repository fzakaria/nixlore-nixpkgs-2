From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pyqt6: init at 6.3.1
Date: Tue, 05 Jul 2022 19:09:59 +0000
Message-ID: <177530.c1175406259@nixpkgs.nixlore.dev>
In-Reply-To: <177530@nixpkgs.nixlore.dev>
References: <177530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177530#issuecomment-1175406259
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qutebrowser no longer builds after the last commit:
```
error: Function called without required argument "pytestCHeckHook" at /nix/store/4a10i0gh644haidp2sswr9rwci2hh4jb-source/pkgs/development/python-modules/qmake2cmake/default.nix:10, did you mean "pytestCheckHook"?
```
