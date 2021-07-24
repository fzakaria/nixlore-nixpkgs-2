From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/modules: improve errors for `options`/`config`-mixups
Date: Sat, 24 Jul 2021 22:16:38 +0000
Message-ID: <131205.c886117465@nixpkgs.nixlore.dev>
In-Reply-To: <131205@nixpkgs.nixlore.dev>
References: <131205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131205#issuecomment-886117465
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 This isn't what @Profpatsch has been arguing in above threads. He argues that things like recursion limiting should be a separate function that first transforms the input, then passes it to `toPretty`. I don't really agree personally, I think having such recursion limiting built into `toPretty` would be very useful (hence my two PR's which added that (and more)).
