From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.reason-native: init 2020-07-18-a33f152
Date: Tue, 15 Jun 2021 14:44:54 +0000
Message-ID: <125427.rc651864840@nixpkgs.nixlore.dev>
In-Reply-To: <125427.rc651241442@nixpkgs.nixlore.dev>
References: <125427@nixpkgs.nixlore.dev> <125427.rc651241442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125427#discussion_r651864840
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/reason-native/default.nix b/pkgs/development/ocaml-modules/reason-native/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +      prepkg = import somePath {
> +        inherit callPackage cli buildDunePackage atdgen junit qcheck-core re reason;
> +        inherit (reason-native) console file-context-printer fp pastel rely;
> +      };
> +    in
> +      buildDunePackage
> +        ({
> +          version = "2020-07-18-a33f152";

I wonder how this happened. =/
Anyway, fixed.
