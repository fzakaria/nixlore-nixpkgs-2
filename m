From: "LeifAndersen" <LeifAndersen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Mon, 28 Nov 2022 22:44:38 +0000
Message-ID: <192285.rc1034127349@nixpkgs.nixlore.dev>
In-Reply-To: <192285.rc1031898169@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.rc1031898169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r1034127349
X-GitHub-Login: LeifAndersen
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

Probably a good idea, at least until a front end is packaged. (I tried installing the mastodon frontend and was a bit confused why it said there was no package for it.)
