From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.watchdog: fix darwin-x86_64 build
Date: Sat, 28 May 2022 15:08:09 +0000
Message-ID: <171388.c1140280727@nixpkgs.nixlore.dev>
In-Reply-To: <171388@nixpkgs.nixlore.dev>
References: <171388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171388#issuecomment-1140280727
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I won't have time to work on this for a week or two, and it sounds like there's some additional legwork to do, which in principle I agree should be done.

@jonringer I believe this patch is related to nix. Nix doesn't support the late(r|st) macos sdk which this package requires to compile on macos machines with the later sdk. The package works fine on older sdks without the patch.
