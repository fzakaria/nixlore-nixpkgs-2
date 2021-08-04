From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.evdi: unstable-2021-06-11 -> unstable-2021-07-07
Date: Wed, 04 Aug 2021 14:25:46 +0000
Message-ID: <132599.c892704514@nixpkgs.nixlore.dev>
In-Reply-To: <132599@nixpkgs.nixlore.dev>
References: <132599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132599#issuecomment-892704514
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``` sh
nix-shell -p nix-review --run 'NIXPKGS_ALLOW_UNFREE=1 nixpkgs-review pr 132599'
```

> 5 packages marked as broken and skipped:
linuxPackages-libre.evdi linuxPackages_4_14.evdi linuxPackages_4_4.evdi linuxPackages_4_9.evdi linuxPackages_latest-libre.evdi

> 12 packages built:
displaylink linuxPackages.evdi linuxPackages_4_19.evdi linuxPackages_5_12.evdi linuxPackages_5_13.evdi linuxPackages_5_4.evdi linuxPackages_hardened.evdi linuxPackages_latest_hardened.evdi linuxPackages_lqx.evdi linuxPackages_testing_bcachefs.evdi linuxPackages_xanmod.evdi linuxPackages_zen.evdi
