From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs: make `nixpkgs.config` mergeable
Date: Sun, 09 Oct 2022 21:15:44 +0000
Message-ID: <194207.c1272629597@nixpkgs.nixlore.dev>
In-Reply-To: <194207@nixpkgs.nixlore.dev>
References: <194207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194207#issuecomment-1272629597
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth I pushed a different implementation which makes `nixpkgs.config` a freeform-type using `pkgs/top-level/config.nix`.

Also, I implemented a fairly simple option-type for `packageOverrides` (a similar approach may be used for `nixpkgs.overlays` at some point in the future), but I'm not really sure if this approach is actually a good idea, but I thought I'd push it anyways to get some feedback on this approach %)
