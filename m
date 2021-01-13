From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: 4.23.0 -> 5.9.0
Date: Wed, 13 Jan 2021 20:55:32 +0000
Message-ID: <109090.c759734197@nixpkgs.nixlore.dev>
In-Reply-To: <109090@nixpkgs.nixlore.dev>
References: <109090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109090#issuecomment-759734197
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is failing: https://hydra.nixos.org/build/135047343
```
/nix/store/yi9a1fafijn0nf5m8qkmnl955vi2mncm-python3-3.8.6/bin/python3.8 -c import os; os.chdir('/build/calibre-5.9.0/build/pyqt/pictureflow'); from sipbuild.tools.build import main; main(); --verbose --no-make --qmake /nix/store/cz83r6va5cmpmncdn1gmzrx52mz7ndqn-qtbase-5.15.2-dev/bin/qmake
Traceback (most recent call last):
  File "<string>", line 1, in <module>
ModuleNotFoundError: No module named 'sipbuild'
```
`sipbuild` is provided by sip 5, which is not currently available in nixpkgs
