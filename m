From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] conky: 1.13.1 -> 1.18.0
Date: Tue, 23 May 2023 21:28:46 +0000
Message-ID: <217224.c1560145159@nixpkgs.nixlore.dev>
In-Reply-To: <217224@nixpkgs.nixlore.dev>
References: <217224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217224#issuecomment-1560145159
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

deployed to x86_64 and aarch64, did not test all features, but default `conky` is working as expected 👍️

do note that [upstream](https://github.com/brndnmtthws/conky/blob/7807ea60da6aac351eb3ba26e06e7d0653c44afc/flake.nix#L48) builds with `lua5_4` whereas [we still specify this](https://github.com/NixOS/nixpkgs/blob/b1a6fd2318766fd9b5d48c7b0ba58c7880ab068e/pkgs/top-level/all-packages.nix#L26622) as `lua5_3`.

not sure if this discrepancy is new with 1.13.1 -> 1.18.0, but it may be wise to upgrade that dependency to lua5_4 here as well.
