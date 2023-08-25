From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] box64: 0.2.2 -> 0.2.4
Date: Fri, 25 Aug 2023 07:35:49 +0000
Message-ID: <250877.r1595111914@nixpkgs.nixlore.dev>
In-Reply-To: <250877@nixpkgs.nixlore.dev>
References: <250877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250877#pullrequestreview-1595111914
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This bump breaks the game I most commonly use box64 for, and it took me awhile to find another game that I could get working with any version of box64 in general, but the bump *does* seem to work fine with another one.

![20230825_08h40m05s_grim](https://github.com/NixOS/nixpkgs/assets/23431373/2ae855af-52bd-44fb-85e7-8c9ca16b920f)

Maybe a game/library-specific regression in box64, so I'll report that upstream when I have more time. Otherwise LGTM.

> => Dynarec now support RISC-V, large speedup on RISC-V 64, were games are now playable (like Stardew Valley on a Vision Five 2)

Can enable the CMake option for that in a followup PR.

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
