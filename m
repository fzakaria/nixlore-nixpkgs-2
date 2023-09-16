From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildBunModules: init
Date: Sat, 16 Sep 2023 15:58:43 +0000
Message-ID: <221981.c1722259327@nixpkgs.nixlore.dev>
In-Reply-To: <221981@nixpkgs.nixlore.dev>
References: <221981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221981#issuecomment-1722259327
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was thinking about a similar method than what is used here.
https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/servers/web-apps/discourse/default.nix#L203
use fetchYarnDeps for the dependencies and then try to install with yarn and offline mirror.
maybe we need to test with a couple of packages manually (by using these manual steps) before we can make the right abstraction.
