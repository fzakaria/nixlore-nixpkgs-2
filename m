From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos test ref/02 normalise test driver nix expressions
Date: Mon, 07 Jun 2021 18:22:21 +0000
Message-ID: <125973.c856160681@nixpkgs.nixlore.dev>
In-Reply-To: <125973@nixpkgs.nixlore.dev>
References: <125973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125973#issuecomment-856160681
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i did not agree on all parts of the original PR, and all you did was explaining me why my reasoning is wrong or extreme, or how i shall not judge certain things. then you talked about "deals" and then opened a lot of PRs that intertwine a lot of additional changes that make no sense to me, regarding the initial discussion. what ought to be a refactoring that makes it easier to get a certain feature in completely blew up in a random rewrite of half the test driver, for no good technical reason.

i want to achieve that the integration test driver stays free of regression and only gets changes that either solve actual problems or improve the clarity of the architecture. and i don't see these goals matched here.

i am busy, and i imagine that you are, too, and i don't see how this style of working helps getting important things done with as few overhead as possible.
