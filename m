From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-lsp-server: fix aarch64-darwin
Date: Sat, 01 Jan 2022 20:09:03 +0000
Message-ID: <152798.c1003610600@nixpkgs.nixlore.dev>
In-Reply-To: <152798@nixpkgs.nixlore.dev>
References: <152798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152798#issuecomment-1003610600
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You could also use `lib.meta.availableOn stdenv.targetPlatform` rather than having to shadow the availability information of the package.

@risicle `availableOn` only considers two attributes of the package `platforms` and `badPlatforms` in our case a dependency of pyqt5 is broken so unfortunately `availableOn` is not an option.
