From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Fri, 25 Nov 2022 11:38:21 +0000
Message-ID: <192285.rc1032369876@nixpkgs.nixlore.dev>
In-Reply-To: <192285.rc1031898169@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.rc1031898169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r1032369876
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
> @@ -0,0 +1,1012 @@
> [...]
> +            };
> +            admin = {
> +              package = pkgs.akkoma-frontends.admin-fe;
> +              name = "admin-fe";
> +              ref = "stable";
> +            };
> +            mastodon = {
> +              package = pkgs.akkoma-frontends.mastodon-fe;

That is correct – I have not yet packaged any other frontends. I can remove the reference if you think that this would lead to confusion.
