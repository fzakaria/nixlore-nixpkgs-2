From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/plasma5: add a few extra things by default
Date: Sat, 17 Sep 2022 11:58:02 +0000
Message-ID: <175738.c1250058152@nixpkgs.nixlore.dev>
In-Reply-To: <175738@nixpkgs.nixlore.dev>
References: <175738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175738#issuecomment-1250058152
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tlp` is not enabled by default with `nixos-generate-config`.
It is enabled by default by nixos-hardware [on laptops](https://github.com/NixOS/nixos-hardware/blob/master/common/pc/laptop/default.nix#L9), but not if `power-profiles-daemon` is enabled.
I did the same thing that was done on Gnome (which wasn't added in the changelog either). Discussion on 316928e8c15994053fb72252418d2b3197cb5dc1.
