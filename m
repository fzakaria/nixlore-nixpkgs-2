From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium stable 84.0.4147.125 crashes on startup
Date: Thu, 13 Aug 2020 15:53:52 +0000
Message-ID: <95319.c673559592@nixpkgs.nixlore.dev>
In-Reply-To: <95319@nixpkgs.nixlore.dev>
References: <95319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95319#issuecomment-673559592
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @aszlig You mean, chromium bundles its own version of fontconfig 2.10, which is still used inside chromium, and it stumbles over our fontconfig config? Wow.

I don't know... haven't had anything to do with Chromium since years, but since I'm tracking test failures I stumbled on this. Besides Chromium, I could also see the same issue to arise whenever proprietary stuff is involved which bundles an older `fontconfig`. Since we have a bunch of Electron packages that are based on patching pre-built binaries, I'm pretty sure some of them might also be affected.
