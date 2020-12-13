From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: replace wpa_supplicant with iwd in the (minimal) iso image
Date: Sun, 13 Dec 2020 15:07:35 +0000
Message-ID: <105560.c744020842@nixpkgs.nixlore.dev>
In-Reply-To: <105560@nixpkgs.nixlore.dev>
References: <105560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105560#issuecomment-744020842
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also for ppl with those short disconnects, you might want to play with `RoamThreshold`, `DisableRoamingScan` and `BandModifier5Ghz` (see `man iwd.config` for their meaning), and see if that improves things. This sounds like it *could* be caused by a scan triggered for roaming by weak signal strength (perhaps in combination with driver specific issues?). I think roaming is also one of those areas where wpa_supplicant might be a lot more conservative?
