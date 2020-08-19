From: "hpfr" <hpfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "linux: Init 5.8""
Date: Wed, 19 Aug 2020 05:19:29 +0000
Message-ID: <95162.c675857201@nixpkgs.nixlore.dev>
In-Reply-To: <95162@nixpkgs.nixlore.dev>
References: <95162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95162#issuecomment-675857201
X-GitHub-Login: hpfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens It's dependent on systemd 245.7 which as flokli said missed the last round of staging. See https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aopen+staging+next to check the status of staging. As you can see in the commits in #95492, the latest round of staging, systemd 245.7 is pending merge. Once that PR is merged, this PR can be merged, and then it will get to nixos-unstable after the tests pass. So it could be a while...

@flokli also, it appears @vcunat recently [committed](https://github.com/NixOS/nixpkgs/pull/95492/commits/9da079c6ff5e2870485ed014fe388a5c6799753) the contents of this PR to the staging next PR. So can this be closed?
