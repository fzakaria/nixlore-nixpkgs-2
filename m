From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add OCaml packages
Date: Thu, 19 Aug 2021 14:28:26 +0000
Message-ID: <134657.rc692164610@nixpkgs.nixlore.dev>
In-Reply-To: <134657.r734057785@nixpkgs.nixlore.dev>
References: <134657@nixpkgs.nixlore.dev> <134657.r734057785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134657#discussion_r692164610
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/tweetnacl/default.nix b/pkgs/development/ocaml-modules/tweetnacl/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  doCheck = lib.versionAtLeast ocaml.version "4.05";
> +  checkInputs = [ alcotest ];
> +
> +  meta = {
> +    homepage = "https://github.com/vbmithr/ocaml-tweetnacl";
> +    description = "OCaml implementation of TweetNaCl";
> +    longDescription = ''
> +        TweetNaCl is the world's first auditable high-security cryptographic

Indentation here as well
