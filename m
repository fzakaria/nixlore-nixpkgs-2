From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: 4.0.1 -> 4.0.2
Date: Mon, 16 Jan 2023 16:35:52 +0000
Message-ID: <210742.r1250443377@nixpkgs.nixlore.dev>
In-Reply-To: <210742@nixpkgs.nixlore.dev>
References: <210742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210742#pullrequestreview-1250443377
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

nixpkgs-review happy on x86_64 (failure of credslayer is not caused by this change). The failure on Darwin x86_64 is due to #210961.

Result of `nixpkgs-review pr 210742` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- credslayer

  11 packages built:

- compactor
- dbmonster
- haka
- hfinger
- ostinato
- python310Packages.pyshark
- python311Packages.pyshark
- termshark
- tshark (wireshark-cli)
- wifite2
- wireshark (wireshark-qt)

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
