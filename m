From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx: 1.1.100 -> 1.1.181
Date: Tue, 12 Jul 2022 19:40:56 +0000
Message-ID: <181263.c1182382357@nixpkgs.nixlore.dev>
In-Reply-To: <181263@nixpkgs.nixlore.dev>
References: <181263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181263#issuecomment-1182382357
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #173116 (23rd May) r-ryantm hasn't done a single auto update

The last one being https://github.com/NixOS/nixpkgs/commit/38a9ef814bcbcc9e6265c99fe1e47cb67b06ac7d 9th April

Can you put `nixpkgs=./.` like before please.
It wont work if you're in the dir when you run it but it works perfectly from the root and more importantly via the passthru when using the maintainer script (`nix-shell ./maintainers/scripts/update.nix --argstr package ryujinx`) or via the r-ryantm bot

Previous discussion here:
https://github.com/NixOS/nixpkgs/pull/165756#discussion_r836504978
