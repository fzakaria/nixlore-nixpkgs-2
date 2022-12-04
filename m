From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersion.nix_2_3: Remove
Date: Sun, 04 Dec 2022 08:14:59 +0000
Message-ID: <204371.c1336346857@nixpkgs.nixlore.dev>
In-Reply-To: <204371@nixpkgs.nixlore.dev>
References: <204371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204371#issuecomment-1336346857
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd personally _not_ bump minver at this point.  Maybe print a warning, but not hard error.

I mean, everything will still work fine with 2.3, except perhaps downloading from cache.nixos.org &ndash; and only for binaries created *in future* (and it's not like switch's been decided yet).  So at this point, bumping minver feels like introducing breakage without utilizing any benefit in exchange (in nixpkgs).
