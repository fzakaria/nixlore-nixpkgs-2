From: "gaelreyrol" <gaelreyrol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minify: 2.12.8 -> 2.12.9
Date: Tue, 12 Sep 2023 11:30:19 +0000
Message-ID: <254715.rc1322900769@nixpkgs.nixlore.dev>
In-Reply-To: <254715.patch.49fa5fd4c28b@nixpkgs.nixlore.dev>
References: <254715@nixpkgs.nixlore.dev> <254715.patch.49fa5fd4c28b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254715#discussion_r1322900769
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/minify/default.nix b/pkgs/development/web/minify/default.nix
> @@ -46,5 +46,6 @@ buildGoModule rec {
>      changelog = "https://github.com/tdewolff/minify/releases/tag/v${version}";
>      license = licenses.mit;
>      maintainers = with maintainers; [ gaelreyrol ];
> +    mainProgram = "minify";

There is no need to define `mainProgram` as there is only one binary which matches the derivation name.
