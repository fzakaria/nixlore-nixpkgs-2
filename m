From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce `types.raw`
Date: Thu, 24 Feb 2022 09:01:13 +0000
Message-ID: <160489.c1049633000@nixpkgs.nixlore.dev>
In-Reply-To: <160489@nixpkgs.nixlore.dev>
References: <160489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160489#issuecomment-1049633000
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As expected, this broke my config because I was adding my own stuff to `_module.args.utils`. What was less expected is that instead of a module system error I got an infinite recursion ([logs](https://f.monade.li/HVczBe)).

Probably just a "me" problem not worth looking into as I couldn't reproduce that error on a minimal config.
