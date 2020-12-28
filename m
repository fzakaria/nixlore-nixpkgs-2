From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/59] autoconf: 2.69 -> 2.70
Date: Mon, 28 Dec 2020 19:51:08 +0000
Message-ID: <106663.c751844006@nixpkgs.nixlore.dev>
In-Reply-To: <106663@nixpkgs.nixlore.dev>
References: <106663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106663#issuecomment-751844006
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Curious, this PR already *did* set `autoreconfHook = autoreconfHook269` in `all-packages.nix`. If I remove it from there, I get the same error log. I wonder how we managed to make this a cross-only regression.
