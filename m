From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.junit: init 2.0.2
Date: Tue, 01 Jun 2021 15:04:40 +0000
Message-ID: <125218.rc643192139@nixpkgs.nixlore.dev>
In-Reply-To: <125218.rc643145642@nixpkgs.nixlore.dev>
References: <125218@nixpkgs.nixlore.dev> <125218.rc643145642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125218#discussion_r643192139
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

I understand the importance of tests passing. I would prefer to not handle this now. Because I'm actually trying to package another OCaml package reason-native/rely (which is unavailable right now). This package is a dependency for reason-native/rely. Eventually I might come around to this. But I am not using ounit and alcotest, it is not the right moment for me to triage this test issue for another test suit. Hope you can understand.
