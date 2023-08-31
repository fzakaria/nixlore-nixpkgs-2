From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meme-bingo-web: init at 0.2.0
Date: Thu, 31 Aug 2023 18:15:29 +0000
Message-ID: <252600.rc1312033189@nixpkgs.nixlore.dev>
In-Reply-To: <252600.patch.ee2157c015e1@nixpkgs.nixlore.dev>
References: <252600@nixpkgs.nixlore.dev> <252600.patch.ee2157c015e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252600#discussion_r1312033189
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/meme-bingo-web.nix b/nixos/modules/services/web-apps/meme-bingo-web.nix
> @@ -0,0 +1,95 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.meme-bingo-web = {
> +      description = "A web app for playing meme bingos.";
> +      wantedBy = [ "multi-user.target" ];
> +
> +      environment = env;

Is this `env` used elsewhere?
