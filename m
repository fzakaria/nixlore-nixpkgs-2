From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.cudf: init 0.9
Date: Thu, 10 Jun 2021 20:34:13 +0000
Message-ID: <126483.rc649512423@nixpkgs.nixlore.dev>
In-Reply-To: <126483.rc649481275@nixpkgs.nixlore.dev>
References: <126483@nixpkgs.nixlore.dev> <126483.rc649481275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126483#discussion_r649512423
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cudf/default.nix b/pkgs/development/ocaml-modules/cudf/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    "all"
> +    "opt"
> +  ];
> +  buildInputs = [
> +    findlib
> +    glib
> +    ocaml
> +    ocaml_extlib

My struggle to know what should be propagated or not is because I don't have a test application for all these dependencies I'm porting, once my target (Esy) builds, I can make all the optimizations and add tests and make a new PR handling it. I understand this is not ideal. But I think it is close. If I had not broken down the dependencies into different PRs, it would be a huge PR and I dread that.

Thanks for all the patience you are having with me. It is noted and appreciated.
