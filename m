From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stork: unbreak on x86_64-darwin
Date: Fri, 23 Dec 2022 09:45:12 +0000
Message-ID: <207324.c1363793447@nixpkgs.nixlore.dev>
In-Reply-To: <207324@nixpkgs.nixlore.dev>
References: <207324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207324#issuecomment-1363793447
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank btw, there are other packages that can be fixed the same way you fixed stork, feel free to have a look if you have some spare cycles - i'll review/test/merge if you tag me in your PR:

```
pkgs/applications/audio/snapcast/default.nix
pkgs/applications/graphics/vengi-tools/default.nix
pkgs/applications/version-management/got/default.nix
pkgs/development/interpreters/python/rustpython/default.nix
pkgs/servers/search/qdrant/default.nix
pkgs/tools/filesystems/squashfs-tools-ng/default.nix
pkgs/tools/system/plan9port/default.nix
```
