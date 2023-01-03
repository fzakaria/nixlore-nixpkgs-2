From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bottles: fix gstreamer for 32 bit
Date: Tue, 03 Jan 2023 11:35:26 +0000
Message-ID: <207687.c1369667588@nixpkgs.nixlore.dev>
In-Reply-To: <207687@nixpkgs.nixlore.dev>
References: <207687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207687#issuecomment-1369667588
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@m911t Did you build Bottles with
```bash
nix-build -A bottles https://github.com/NixOS/nixpkgs/archive/pull/207687/head.tar.gz
```
and launched it with the path returned? (`/nix/store/1zd5figf0v0mw7gkaa2hsgl8zc804cnw-bottles/bin/bottles`)
