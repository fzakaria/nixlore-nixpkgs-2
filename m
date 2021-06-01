From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.junit: init 2.0.2
Date: Tue, 01 Jun 2021 15:01:00 +0000
Message-ID: <125218.rc643188863@nixpkgs.nixlore.dev>
In-Reply-To: <125218.rc643145642@nixpkgs.nixlore.dev>
References: <125218@nixpkgs.nixlore.dev> <125218.rc643145642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125218#discussion_r643188863
X-GitHub-Login: sternenseemann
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

Compilation is usually a good indicator, but failing tests may (or may not) indicate problems in the interaction between a package  and nix, so some investigation is usually good. Reporting a bug upstream and linking the issue in a comment may also be a good idea.
