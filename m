From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comby: init at 1.5.1
Date: Wed, 02 Jun 2021 21:04:38 +0000
Message-ID: <123986.c853381725@nixpkgs.nixlore.dev>
In-Reply-To: <123986@nixpkgs.nixlore.dev>
References: <123986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123986#issuecomment-853381725
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added `doCheck = true;` (and had to add `cacert` to the check inputs), but didn’t see any test output, so I’m not 100% sure the tests run correctly.

I’ve also noticed that in the meantime, Comby 1.6.0 was released. I’d be happy to update this PR if I can get it to build. Right now I’m getting build errors because `comby-kernel` needs `comby.vangstrom` (as stated [in the dune file](https://github.com/comby-tools/comby/blob/master/lib/kernel/matchers/dune)), but I don’t know how to package `comby.vangstrom` (it seems to be in the `lib/vendored` directory).
