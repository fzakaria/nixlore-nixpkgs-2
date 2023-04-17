From: "lasers" <lasers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cemu: 2.0-32 -> 2.0-36
Date: Mon, 17 Apr 2023 20:00:44 +0000
Message-ID: <226399.c1512002786@nixpkgs.nixlore.dev>
In-Reply-To: <226399@nixpkgs.nixlore.dev>
References: <226399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226399#issuecomment-1512002786
X-GitHub-Login: lasers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>upstream stops considering 2.0-XX experimental

I think upstream provide the users with `2.0-XX (experimental)` . Compiling  from source always give us  `2.0 (experimental)`. Went through several cemu iterations with `2.0 (experimental)` without seeing release numbers... at least without a bit more of digging. Any objection to doing this as `2.0-XX (experimental)` this time?

Initially, I think `2.0-33` is sufficient though because we don't have non-experimental `cemu` packaged nor do I think users will want to use non-experimental `cemu`. If/when stable releases start coming, they might be `Cemu 2.1`, `Cemu 2.2` or such. EDIT: I'll also update this to `34`. Just waiting on your answer first. :-)
