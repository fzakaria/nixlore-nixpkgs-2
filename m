From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init: lib.{collect',flattenAttrs}
Date: Fri, 28 Jun 2024 09:38:53 +0000
Message-ID: <221608.rc1658431956@nixpkgs.nixlore.dev>
In-Reply-To: <221608.rc1657830725@nixpkgs.nixlore.dev>
References: <221608@nixpkgs.nixlore.dev> <221608.rc1657830725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221608#discussion_r1658431956
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -564,6 +564,115 @@ runTests {
>      };
>    };
>  
> +  # code from the example
> +  testCollect'Example = let

I think this is a PrimeExample of an unnecessary rule that may lead to more discomfort rather than less.

To be fair, I wouldn't actually call it a _prime_ example, but I couldn't resist the pun, and it actually makes a point!
However, test names are a bit inconsequential.
