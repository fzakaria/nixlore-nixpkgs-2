From: "TheSirC" <TheSirC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vmware-horizon-client
Date: Thu, 24 Aug 2023 06:16:21 +0000
Message-ID: <249051.c1691066284@nixpkgs.nixlore.dev>
In-Reply-To: <249051@nixpkgs.nixlore.dev>
References: <249051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249051#issuecomment-1691066284
X-GitHub-Login: TheSirC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package built fine without hiccups : 

```shell
example-unfree-package> patching sources
example-unfree-package> updateAutotoolsGnuConfigScriptsPhase
example-unfree-package> configuring
example-unfree-package> no configure script, doing nothing
example-unfree-package> building
example-unfree-package> no Makefile or custom buildPhase, doing nothing
example-unfree-package> installing
example-unfree-package> post-installation fixup
example-unfree-package> shrinking RPATHs of ELF executables and libraries in /nix/store/fpvihxhzqvzni9mkgbkwh0hxz1wnha6i-example-unfree-package-1.0
example-unfree-package> checking for references to /build/ in /nix/store/fpvihxhzqvzni9mkgbkwh0hxz1wnha6i-example-unfree-package-1.0...
example-unfree-package> patching script interpreter paths in /nix/store/fpvihxhzqvzni9mkgbkwh0hxz1wnha6i-example-unfree-package-1.0
example-unfree-package> stripping (with command strip and flags -S -p) in  /nix/store/fpvihxhzqvzni9mkgbkwh0hxz1wnha6i-example-unfree-package-1.0/bin

```
