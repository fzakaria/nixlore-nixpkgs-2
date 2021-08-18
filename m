From: "putchar" <putchar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add OCaml packages
Date: Wed, 18 Aug 2021 22:13:30 +0000
Message-ID: <134657.rc691640239@nixpkgs.nixlore.dev>
In-Reply-To: <134657.patch.1db2148d3e7b@nixpkgs.nixlore.dev>
References: <134657@nixpkgs.nixlore.dev> <134657.patch.1db2148d3e7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134657#discussion_r691640239
X-GitHub-Login: putchar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/callipyge/default.nix b/pkgs/development/ocaml-modules/callipyge/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  propagatedBuildInputs = [ fmt eqaf ];
> +
> +  doCheck = true;
> +  checkInputs = [ alcotest ];
> +
> +  meta = {
> +    homepage = "https://github.com/oklm-wsh/Callipyge";

i think the homepage should be `https://github.com/oklm-wsh/callipyge` instead of `https://github.com/oklm-wsh/Callipyge`
