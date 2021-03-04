From: "ralph-amissah" <ralph-amissah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ldc: 1.24.0 -> 1.25.1 update (fixes broken) ldc and enable dub to build with alternative D compilers #115028
Date: Thu, 04 Mar 2021 21:10:05 +0000
Message-ID: <115133.c790945172@nixpkgs.nixlore.dev>
In-Reply-To: <115133@nixpkgs.nixlore.dev>
References: <115133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115133#issuecomment-790945172
X-GitHub-Login: ralph-amissah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re: dub, not sure about the changes to dub default nix between the two patches posted; implemented request without double checking and only tested  now (sorry) but: removing the -f flag (using only -r instead of -rf) as requested in #115028  SuperSandro2000 results in a build failure for: nix-shell -p dub --pure
(it builds when the -f flag is retained) should/may I revert? (i.e. reintroduce -rf)
see: https://github.com/NixOS/nixpkgs/pull/115028
