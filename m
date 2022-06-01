From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlformat: 0.21.0 -> 0.22.4
Date: Wed, 01 Jun 2022 16:38:19 +0000
Message-ID: <175670.rc887016029@nixpkgs.nixlore.dev>
In-Reply-To: <175670.patch.e4fc3bea2fbe@nixpkgs.nixlore.dev>
References: <175670@nixpkgs.nixlore.dev> <175670.patch.e4fc3bea2fbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175670#discussion_r887016029
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1491,6 +1491,19 @@ mapAliases ({
> [...]
> +  ocamlformat_0_14_1 = throw "ocamlformat_0_14_1 has been removed in favor of newer versions";
> +  ocamlformat_0_14_2 = throw "ocamlformat_0_14_2 has been removed in favor of newer versions";
> +  ocamlformat_0_14_3 = throw "ocamlformat_0_14_3 has been removed in favor of newer versions";
> +  ocamlformat_0_15_0 = throw "ocamlformat_0_15_0 has been removed in favor of newer versions";
> +  ocamlformat_0_15_1 = throw "ocamlformat_0_15_1 has been removed in favor of newer versions";
> +  ocamlformat_0_16_0 = throw "ocamlformat_0_16_0 has been removed in favor of newer versions";
> +  ocamlformat_0_17_0 = throw "ocamlformat_0_17_0 has been removed in favor of newer versions";
> +  ocamlformat_0_18_0 = throw "ocamlformat_0_18_0 has been removed in favor of newer versions";

Please add a comment with the date when this was added: `# Added 2022-06-01`
