From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init: lib.{collect',flattenAttrs}
Date: Thu, 27 Jun 2024 21:21:45 +0000
Message-ID: <221608.rc1657830725@nixpkgs.nixlore.dev>
In-Reply-To: <221608.patch.d65b3968a0a1@nixpkgs.nixlore.dev>
References: <221608@nixpkgs.nixlore.dev> <221608.patch.d65b3968a0a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221608#discussion_r1657830725
X-GitHub-Login: hsjobeki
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

Maybe 
```suggestion
  testCollectPrimeExample = let
```

Since your test seems to be the first one that tests a function ending in "prime", following test contributions might the naming convention.

These are a little awkward to type:

`mapAttrs'Example`
`overrideScope'Example`
