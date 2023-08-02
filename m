From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [staging-next] Fix perlPackages breakage
Date: Wed, 02 Aug 2023 08:10:18 +0000
Message-ID: <246585.r1558445586@nixpkgs.nixlore.dev>
In-Reply-To: <246585@nixpkgs.nixlore.dev>
References: <246585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246585#pullrequestreview-1558445586
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Uh, perl upgrades are difficult to compare on Hydra, as they get analyzed as thousands of new and removed jobs.

Anyway, diffs look OK at a glance.  Packages build for me on x86_64-linux and they failed on Hydra (except for `.BerkeleyDB` which only failed for aarch64-darwin in there, just as with Perl 5.36).

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
