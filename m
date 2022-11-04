From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: don't give daemon by default high io priority
Date: Fri, 04 Nov 2022 23:33:25 +0000
Message-ID: <199572.r1169267728@nixpkgs.nixlore.dev>
In-Reply-To: <199572@nixpkgs.nixlore.dev>
References: <199572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199572#pullrequestreview-1169267728
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I gave this a whirl and ran a build with a few hundred derivations. I didn't observe any slowdown, though I did notice a small amount of stuttering during video playback (which is normal for my system, likely because I'm running ZFS on root).

Reviewed-by: Majiir <Majiir@users.noreply.github.com>
