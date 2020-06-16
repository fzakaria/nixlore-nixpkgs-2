From: "simonchatts" <simonchatts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonRecompileBytecodeHook regressions
Date: Tue, 16 Jun 2020 14:38:31 +0000
Message-ID: <90516.c644807534@nixpkgs.nixlore.dev>
In-Reply-To: <90516@nixpkgs.nixlore.dev>
References: <90516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90516#issuecomment-644807534
X-GitHub-Login: simonchatts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Copying over from the wrong thread for completeness): `python3Packages.invoke`.

This package includes [vendored YAML packages for both Python 2 and 3](https://github.com/pyinvoke/invoke/tree/master/invoke/vendor), and ignores the unwanted one at build time. But `pythonRecompileBytecodePhase` hits syntax errors for the Python2 code.
