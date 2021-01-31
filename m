From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin stdenv can't bootstrap on macOS 11.0 Big Sur
Date: Sun, 31 Jan 2021 13:12:34 +0000
Message-ID: <104580.c770380612@nixpkgs.nixlore.dev>
In-Reply-To: <104580@nixpkgs.nixlore.dev>
References: <104580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104580#issuecomment-770380612
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe related: https://github.com/NixOS/nixpkgs/pull/104150#pullrequestreview-579892668.

`nix-build -I nixpkgs=. -A pkgs.pypy` on `staging` fails with `Cannot find C library, ctypes.util.find_library('c') returned None`.

It also shows following errors:

```
[platform:WARNING] ld: warning: directory not found for option '-L/nix/store/0gm1wsc6q4sii8py1kf83isx8aaq03mj-xlibs-wrapper/lib'
[platform:WARNING] ld: warning: directory not found for option '-L/nix/store/pslgzws8yag8fp0srcfk83ky1zxf62mz-apple-framework-Security/lib'
```
