From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: add xdg_utils to PATH
Date: Wed, 21 Oct 2020 19:13:06 +0000
Message-ID: <100560.c713816771@nixpkgs.nixlore.dev>
In-Reply-To: <100560@nixpkgs.nixlore.dev>
References: <100560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100560#issuecomment-713816771
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It can't hurt anything, and it does appear Qt is indeed shelling out to `xdg-open` for this interaction. This may explain the SSO/Google login issues, as I have `xdg-open` in my `$PATH` but other users may not.

I would have tested that myself, but I don't have a way to sign in with SSO to reproduce the behavior. OTH, if someone else _has_ SSO, uninstalling xdg_utils for the sake of testing this shouldn't be difficult.
