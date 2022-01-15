From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] tsm-client: 8.1.8.0 -> 8.1.13.3 (log4j security update), other package and module fixes/improvements
Date: Sat, 15 Jan 2022 11:04:34 +0000
Message-ID: <138386.c1013662765@nixpkgs.nixlore.dev>
In-Reply-To: <138386@nixpkgs.nixlore.dev>
References: <138386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138386#issuecomment-1013662765
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed another update, again caused by log4j:

* update `tsm-client` to yesterday's release 8.1.13.3, which contains further log4j-related fixes according to their security bulletin
* rebase onto fresh `nixos-unstable` (b2737d4980a17cc2b7d600d7d0b32fd7333aca88)

Automated tests pass. A manual test with the new package with a real TSM server also worked (uploaded files without failure/complaint). So this still looks alright.

As this is again a security update, I will promptly update the backport pull requests #150591 and #150590 .
