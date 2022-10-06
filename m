From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: updating all-cabal-hashes do not invalidate callHackage
Date: Thu, 06 Oct 2022 14:52:28 +0000
Message-ID: <194753.c1270202350@nixpkgs.nixlore.dev>
In-Reply-To: <194753@nixpkgs.nixlore.dev>
References: <194753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194753#issuecomment-1270202350
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Except for the comments/names to be updated accordingly, as suggested by @maralorn, I'm fine with this change.
FYI, by default [`nix-gc.timer` has `OnCalendar=weekly`](https://github.com/NixOS/nixpkgs/blob/49c0fd7d6005cab96c597d3c56ab0bade5f436c4/nixos/modules/services/misc/nix-gc.nix#L26).
