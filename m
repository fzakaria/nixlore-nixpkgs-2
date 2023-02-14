From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uwufetch: 2.0 -> 2.1
Date: Tue, 14 Feb 2023 15:58:17 +0000
Message-ID: <216239.c1429980125@nixpkgs.nixlore.dev>
In-Reply-To: <216239@nixpkgs.nixlore.dev>
References: <216239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216239#issuecomment-1429980125
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PKGS appears to be a regression. Looking into it.

OWOS is reset because there's no ASCII art. That's a known issue Consider:
```
$ /nix/store/xal89rmvaxlkjm3fbbi9rr54s67xnnyr-uwufetch-2.1/bin/uwufetch -i
   ▄▄▄▄▀▄▄▄▄▄▄▄▄▄▄   louis@harald
 ▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▀   OWOS     nixOwOs
 ▀▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄    MOWODEL  HP 470 G7 Notebook PC
▄▄▄▄▄▄▄▄  ▄▄▄▄▄▄▄▄   KEWNEL   Linuwu 5.15.92 x86_64             
▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄   CPUWU    Inteww(R) Cowe(TM) i7-10510U CPUwU @ 1.80GHz
▀▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄   GPUWU    Inteww COwOpowation CometLake-U GT2 UHD Gwaphics
 ▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▀   MEMOWY   9815 MiB/15831 MiB
  ▀▀▄▄▄▄▄▄▄▄▄▄▄▄     SHEWW    fish
   ▄▄▄▄▄▄▄▄▄▄▄▄      PKGS     0: 
                     UWUPTIME 2d, 4h, 33m
                     ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇

```
