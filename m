From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mercurial: 6.0.3 -> 6.1
Date: Tue, 01 Mar 2022 22:45:01 +0000
Message-ID: <162388.c1055934370@nixpkgs.nixlore.dev>
In-Reply-To: <162388@nixpkgs.nixlore.dev>
References: <162388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162388#issuecomment-1055934370
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos x86_64, `tortoisehg` fails to build with:

```
running install tests
test: thg smoke test
QStandardPaths: XDG_RUNTIME_DIR not set, defaulting to '/build/runtime-nixbld'
Fontconfig error: Cannot load default config file: No such file: (null)
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
This plugin does not support propagateSizeHints()
This plugin does not support raise()
thg help output was not captured. Seems like package is broken.
```
