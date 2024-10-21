From: "WinstonHartnett" <WinstonHartnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `users.users.<name>.autoSubUidGidRange = true` creates overlapping Ids for normal and system users
Date: Mon, 21 Oct 2024 23:07:53 +0000
Message-ID: <259588.c2427897496@nixpkgs.nixlore.dev>
In-Reply-To: <259588@nixpkgs.nixlore.dev>
References: <259588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259588#issuecomment-2427897496
X-GitHub-Login: WinstonHartnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, ran into this too. The bit that updates user [info is here](https://github.com/NixOS/nixpkgs/blob/81e8f48ebdecf07aab321182011b067aafc78896/nixos/modules/config/users-groups.nix#L653C1-L663C1) by calling [this perl script](https://github.com/NixOS/nixpkgs/blob/440e21d286d33129f3eb8da73eaff46480d1289a/nixos/modules/config/update-users-groups.pl).
