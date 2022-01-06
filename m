From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] tsm-client: 8.1.8.0 -> 8.1.13.3 (log4j security update), other package and module fixes/improvements
Date: Thu, 06 Jan 2022 10:20:39 +0000
Message-ID: <138386.c1006447249@nixpkgs.nixlore.dev>
In-Reply-To: <138386@nixpkgs.nixlore.dev>
References: <138386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138386#issuecomment-1006447249
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed another update, due to log4j:

* update `tsm-client` to yesterday's release 8.1.13.2, which contains further log4j-related fixes according to their security bulletin
* rebase onto fresh `nixos-unstable` (78cd22c1b8604de423546cd49bfe264b786eca13)

Automated tests pass.  A manual test with the new package with a real TSM server also worked (uploaded files without failure/complaint).  So this looks alright.

As this is again a security update, I will promptly update the backport pull requests https://github.com/NixOS/nixpkgs/pull/150591 and https://github.com/NixOS/nixpkgs/pull/150590 .
