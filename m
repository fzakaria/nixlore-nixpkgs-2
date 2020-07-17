From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sile: 0.10.4 -> 0.10.9
Date: Fri, 17 Jul 2020 13:57:54 +0000
Message-ID: <92152.c660121657@nixpkgs.nixlore.dev>
In-Reply-To: <92152@nixpkgs.nixlore.dev>
References: <92152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92152#issuecomment-660121657
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SILE v0.10.7 is out now and has one change that will affect Nix packaging. As documented in [v0.10.6 release notes](https://github.com/sile-typesetter/sile/releases/tag/v0.10.6) there are new flags for `./configure`, namely `--with-manual` and `--with-examples`. Enabling them will cause `make install` to install those respective resources to the distro's `$(docdir)` (as reported by automake). This probably obsoletes the postInstall function in this package, but I'm not exactly sure how to proceed. I'm happy to add this update to this PR or open a new one, or let somebody else that knows what they are doing take care of the change.
