From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] retroarch: 1.8.5 -> 1.9.2
Date: Tue, 16 Nov 2021 21:09:54 +0000
Message-ID: <146295.c970681235@nixpkgs.nixlore.dev>
In-Reply-To: <146295@nixpkgs.nixlore.dev>
References: <146295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146295#issuecomment-970681235
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need some help here:
- The cores appear on the `retroarch` (after doing a `retroarch.override { cores = with libretro; [...] };` but I can't them to start a game (they don't appear on the available cores).
- ~~`retroarch` itself is missing resource files (so no icons, wrong font, etc)~~ (also happening on `master`, using `Update Assets` from the menu fixes it).
