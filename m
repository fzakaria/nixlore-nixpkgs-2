From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meme-bingo-web: init at 0.2.0
Date: Thu, 31 Aug 2023 20:58:05 +0000
Message-ID: <252600.rc1312221991@nixpkgs.nixlore.dev>
In-Reply-To: <252600.rc1312033189@nixpkgs.nixlore.dev>
References: <252600@nixpkgs.nixlore.dev> <252600.rc1312033189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252600#discussion_r1312221991
X-GitHub-Login: auroraanna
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

no, I guess it can just be defined below
