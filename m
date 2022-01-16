From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.frozendict` is failing its tests on darwin
Date: Sun, 16 Jan 2022 22:34:09 +0000
Message-ID: <146765.c1013966285@nixpkgs.nixlore.dev>
In-Reply-To: <146765@nixpkgs.nixlore.dev>
References: <146765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146765#issuecomment-1013966285
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if I did it correctly, `pip install --force frozendict-2.1.0*` in the original instructions didn't work for me, so I did `pip install .`, but all the tests pass:
```
(venv) bash-5.1$ python --version
Python 3.9.9
(venv) bash-5.1$ clang --version
Apple clang version 12.0.5 (clang-1205.0.22.11)
Target: x86_64-apple-darwin21.1.0
Thread model: posix
InstalledDir: /Library/Developer/CommandLineTools/usr/bin
(venv) bash-5.1$ sw_vers
ProductName:	macOS
ProductVersion:	12.0.1
BuildVersion:	21A559
```
