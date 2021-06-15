From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.reason-native: init 2020-07-18-a33f152
Date: Tue, 15 Jun 2021 14:46:39 +0000
Message-ID: <125427.rc651866613@nixpkgs.nixlore.dev>
In-Reply-To: <125427.rc651240606@nixpkgs.nixlore.dev>
References: <125427@nixpkgs.nixlore.dev> <125427.rc651240606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125427#discussion_r651866613
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/reason-native/rely-junit-reporter.nix b/pkgs/development/ocaml-modules/reason-native/rely-junit-reporter.nix
> @@ -0,0 +1,23 @@
> [...]
> +  pname = "rely-junit-reporter";
> +
> +  buildInputs = [
> +    reason
> +  ];
> +
> +  propagatedBuildInputs = [
> +    atdgen

Done.
