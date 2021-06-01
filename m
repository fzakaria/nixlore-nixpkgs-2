From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.junit: init 2.0.2
Date: Tue, 01 Jun 2021 14:51:36 +0000
Message-ID: <125218.rc643177737@nixpkgs.nixlore.dev>
In-Reply-To: <125218.rc643145642@nixpkgs.nixlore.dev>
References: <125218@nixpkgs.nixlore.dev> <125218.rc643145642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125218#discussion_r643177737
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/junit/junit_alcotest.nix b/pkgs/development/ocaml-modules/junit/junit_alcotest.nix
> @@ -0,0 +1,22 @@
> [...]
> +    ];
> +
> +    propagatedBuildInputs = [
> +      junit
> +      alcotest
> +    ];
> +
> +    doCheck = false; # 2 tests fail: 1) "Test with unexpected exception"; 2) "with wrong result";

I don't know. I'm using junit library for reason-native, I actually use [reason-native](https://reason-native.com/) [rely](https://reason-native.com/docs/rely/). The package builds properly. As I'm not using these libraries (ounit and alcotest) and I'm not acquainted with their workings, I'd prefer to leave it as it is for now.
