From: "lightdiscord" <lightdiscord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: protonmail-bridge: 1.2.3-1 -> 1.3.3-1
Date: Sun, 23 Aug 2020 12:21:05 +0000
Message-ID: <96036.c678767498@nixpkgs.nixlore.dev>
In-Reply-To: <96036@nixpkgs.nixlore.dev>
References: <96036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96036#issuecomment-678767498
X-GitHub-Login: lightdiscord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure why, but it appears to be building and running with qt 5.12, still. Despite qtbase being 5.14.

`protonmail-bridge` is called using `libsForQt512.callPackage` in [pkgs/top-level/all-packages.nix](https://raw.githubusercontent.com/NixOS/nixpkgs/master/pkgs/top-level/all-packages.nix). You need to replace it with `libsForQt5` or `libsForQt514`.

But I thought they were using qt 5.13 so I don't know if it will work with 5.14.
