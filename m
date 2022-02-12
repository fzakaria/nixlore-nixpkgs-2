From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nut: nut-scanner can't find dynamic libraries at runtime
Date: Sat, 12 Feb 2022 19:49:42 +0000
Message-ID: <91730.c1037428272@nixpkgs.nixlore.dev>
In-Reply-To: <91730@nixpkgs.nixlore.dev>
References: <91730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91730#issuecomment-1037428272
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still an issue:
```
 > /nix/store/h3l3m38hw04wif0j3axf1nrb86l79cw3-nut-2.7.4/bin/nut-scanner -C
USB library not found. USB search disabled.
Neon library not found. XML search disabled.
AVAHI client library not found. AVAHI search disabled.
IPMI library not found. IPMI search disabled.
No start IP, skipping NUT bus (old connect method)
```
And I guess the maintainers do not want to support `LD_LIBRARY_PATH`. So what are some other options?
