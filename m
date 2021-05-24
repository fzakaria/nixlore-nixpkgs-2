From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: fix sandbox-paths option
Date: Mon, 24 May 2021 08:49:18 +0000
Message-ID: <123970.c846889168@nixpkgs.nixlore.dev>
In-Reply-To: <123970@nixpkgs.nixlore.dev>
References: <123970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123970#issuecomment-846889168
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this broke `nixUnstable` by overriding the default value of `/bin/sh=/nix/store/...busybox.../bin/busybox`. The underlying Nix issue should have been fixed by https://github.com/NixOS/nix/commit/b87f84cf55b4ca666b31c511e2489789e3322da4 , so it should be safe to revert this
