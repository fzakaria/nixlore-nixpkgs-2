From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calamares-nixos-extensions: 0.3.11 -> 0.3.12
Date: Thu, 11 May 2023 04:43:50 +0000
Message-ID: <230694.r1421745770@nixpkgs.nixlore.dev>
In-Reply-To: <230694@nixpkgs.nixlore.dev>
References: <230694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230694#pullrequestreview-1421745770
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Okay I did an trivial installation and it sounds nice (well I believe this is tested by multiple users already :see_no_evil:)

https://github.com/NixOS/nixpkgs/assets/20080233/9d9fde40-a009-4b69-b7f6-ab82578774de

Confirmed Budgie can be installed and the installed Budgie starts

https://github.com/NixOS/nixpkgs/assets/20080233/11bf8e45-fa84-4ac3-8755-cde4fb6dca9c

Confirmed /boot is required as esp when doing manual partitioning

https://github.com/NixOS/nixpkgs/assets/20080233/ec38e54c-ed28-406f-b7dc-587cbfaf76c6

We really want to have budgie and deepin (well ideally we can have https://github.com/NixOS/calamares-nixos-extensions/pull/20 as well) added as installation option in 23.05. I am not 100% sure if changing default esp can be ~~accpected~~ accepted during [freeze](https://github.com/NixOS/nixpkgs/issues/223562), I do think just for fresh installations this should be fine :thinking: (If RMs don't respond I guess I will do the merge soon™)

Reviewed-by: bobby285271 <bobby285271@users.noreply.github.com>
