From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.findFirst`: Add tests and make lazier
Date: Tue, 06 Jun 2023 15:07:07 +0000
Message-ID: <235267.rc1219824866@nixpkgs.nixlore.dev>
In-Reply-To: <235267.rc1213462735@nixpkgs.nixlore.dev>
References: <235267@nixpkgs.nixlore.dev> <235267.rc1213462735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235267#discussion_r1219824866
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -518,6 +518,30 @@ runTests {
> [...]
> +    expected = 6;
> +  };
> +
> +  testFindFirstExample2 = {
> +    expr = findFirst (x: x > 9) 7 [ 1 6 4 ];
> +    expected = 7;
> +  };
> +

Added some more tests
