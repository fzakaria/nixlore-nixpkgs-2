From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/strings: call toString within hasInfix
Date: Wed, 27 Apr 2022 06:59:32 +0000
Message-ID: <170090.rc859449685@nixpkgs.nixlore.dev>
In-Reply-To: <170090.rc859111796@nixpkgs.nixlore.dev>
References: <170090@nixpkgs.nixlore.dev> <170090.rc859111796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170090#discussion_r859449685
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -251,6 +251,31 @@ runTests {
> [...]
> +    expected = true;
> +  };
> +
> +  testHasInfixPath = {
> +    expr = hasInfix "tests" ./.;
> +    expected = true;
> +  };
> +

This test is failing. How do we fix it?
