From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [staging] perlPackages: bulk update
Date: Sat, 13 Feb 2021 17:23:21 +0000
Message-ID: <112386.c778648844@nixpkgs.nixlore.dev>
In-Reply-To: <112386@nixpkgs.nixlore.dev>
References: <112386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112386#issuecomment-778648844
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `ExtUtils::CBuilder` since it is in core, and defined twice in perl-packages.nix TODO (0.280235 fixes compilation on darwin with XCode 12, perl 5.32.1 has 0.280234)

I included to `perlPackages` the packages which has CPAN's version newer than core's, and removed when the versions match.
So probably `ExtUtils::CBuilder` is worth reincluding.
I will try to run `cpan2nix` on top of this PR + #110654 to see what it will find.
