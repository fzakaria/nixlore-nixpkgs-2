From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next 2022-02-22
Date: Mon, 14 Mar 2022 04:10:37 +0000
Message-ID: <161366.c1066319937@nixpkgs.nixlore.dev>
In-Reply-To: <161366@nixpkgs.nixlore.dev>
References: <161366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161366#issuecomment-1066319937
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be unrelated since I just updated my BIOS version due to a security advisory (Gigabyte Aorus Elite Wifi from F31 to F36) but there seems to be instability during boot + XMP memory profile. (Sometimes it will complain about zstd compression being corrupted but will boot consistently fine with XMP disabled)

> Major vulnerabilities updates, customers are strongly encouraged to update to this release at the earliest. Credits to "Assaf Carlsbad and Itai Liba from SentinelOne"

https://www.gigabyte.com/Motherboard/X570-AORUS-ELITE-WIFI-rev-1x/support#support-dl-bios

Warning: The release notes do indicate that it isn't possible to rollback that BIOS update.

https://user-images.githubusercontent.com/303897/158103156-424251fb-0fe0-4421-9a0f-14e966d1abea.png

Mentioning since I have been using staging-next since the beginning of march.

Another issue I have been experiencing is that sound gets stuck (and sometimes gets video players stuck or they play without sound) workaround is to switch sound outputs to another and then back and then the glitch gets temporarily solved. (Happened in both in master and staging-next before I did the BIOS update, thinking it might be a kernel bug but haven't found anything on journalctl)
