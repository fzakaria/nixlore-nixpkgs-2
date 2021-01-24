From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] flutter/dart: remove non-stable versions and bump
Date: Sun, 24 Jan 2021 12:59:51 +0000
Message-ID: <109477.c766344078@nixpkgs.nixlore.dev>
In-Reply-To: <109477@nixpkgs.nixlore.dev>
References: <109477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109477#issuecomment-766344078
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In an perfect world there would be something like pub2nix :) But if flutter_tools is something that doesn't evolve with every version I think we are fine here.

I think how this derivation is currently it could eventually evolve to a more generic build (like `buildDartPackage`), since it is not that different from other derivations from other languages (like `buildGoPackage`).

>  Maybe a possibility to override this hash from mkFlutter would be nice.

Coincidentally had the same idea. Please test it with commit 1b838f969c699cdc4fd09f6b91dfdd300f36e110 (everything is the same so it will not even trigger a build).

Can you review and approve @PeterZainzinger? Also need re-reviews from @GRBurst @ericdallo @babariviere and @SuperSandro2000.
