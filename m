From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta.nix, lib/types.nix: type check changes, more documentation
Date: Sat, 01 Oct 2022 20:04:59 +0000
Message-ID: <191171.c1264467103@nixpkgs.nixlore.dev>
In-Reply-To: <191171@nixpkgs.nixlore.dev>
References: <191171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191171#issuecomment-1264467103
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm [pretty sure OfBorg already runs the check](https://github.com/NixOS/ofborg/search?q=checkMeta) because when the default was false *somebody had to do the checks*. The performed checks are minimal compared to my initial proposal (iterate over one attrset with a shallow type check vs a full module system instantiation); benchmarks are not on my priority list right now.

Regarding the breakage this caused, this can easily be worked around by manually specifying `checkMeta = false;` until all outstanding issues have been resolved.
