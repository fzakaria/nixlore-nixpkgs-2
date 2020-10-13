From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/mariadb: Fix when running without aliases
Date: Tue, 13 Oct 2020 16:14:46 +0000
Message-ID: <100413.c707851970@nixpkgs.nixlore.dev>
In-Reply-To: <100413@nixpkgs.nixlore.dev>
References: <100413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100413#issuecomment-707851970
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This only seems to be the case on release-20.09, but not on master:
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/perl-packages.nix#L4439
- https://github.com/NixOS/nixpkgs/blob/release-20.09/pkgs/top-level/perl-packages.nix#L22455

Ah, staging hasn't been merged into master since then: https://github.com/NixOS/nixpkgs/blob/staging/pkgs/top-level/perl-packages.nix#L22909
