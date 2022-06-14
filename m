From: "m1-s" <m1-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: Typecheck TestScript
Date: Tue, 14 Jun 2022 19:54:05 +0000
Message-ID: <171280.c1155650906@nixpkgs.nixlore.dev>
In-Reply-To: <171280@nixpkgs.nixlore.dev>
References: <171280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171280#issuecomment-1155650906
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This is pretty trivial to fix and could have been done in this PR...
> 
> Thank you for helping out!
> 
> I'm surprised that we didn't catch these errors despite the many ofborg builds. I wish it was feasible to run all tests before merging, but it takes a lot of resources and effort to chunk them up and weed through the false positives.
> 
> At least now we have a hydra page that lists the failing drivers; https://hydra.nixos.org/jobset/nixos/trunk-combined with search `nixos.tests.allDrivers`.
> 
> @m1-s would you be able to have a look and fix some types or disable typechecking on some errors that remain?

Will do. Give me a couple of days. It was a bit reckless by me to just add this typechecking without fixing the tests that it breaks.
