From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scanservjs: init at 2.27.1; nixos/scanservjs: init
Date: Sun, 08 Dec 2024 13:22:05 +0000
Message-ID: <249806.c2525872821@nixpkgs.nixlore.dev>
In-Reply-To: <249806@nixpkgs.nixlore.dev>
References: <249806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249806#issuecomment-2525872821
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin build fails, please fix or mark as broken:
```
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing npmBuildHook
chmod: cannot access '/build/source/': No such file or directory
error: builder for '/nix/store/fvf12brcwl1p5nhngiqdwvzap4ffxhz3-scanservjs-client-2.27.1.drv' failed with exit code 1;
```
