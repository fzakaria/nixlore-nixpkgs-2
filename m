From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flarum, nixos/flarum: init at 0.1.0-beta.13
Date: Tue, 01 Sep 2020 02:20:51 +0000
Message-ID: <96869.rc480608097@nixpkgs.nixlore.dev>
In-Reply-To: <96869.patch.9e4055d367a7@nixpkgs.nixlore.dev>
References: <96869@nixpkgs.nixlore.dev> <96869.patch.9e4055d367a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96869#discussion_r480608097
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/flarum.nix b/nixos/modules/services/web-apps/flarum.nix
> @@ -0,0 +1,95 @@
> [...]
> +      user = mkOption {
> +        type = types.str;
> +        default = "nobody";
> +      };
> +
> +      group = mkOption {
> +        type = types.str;
> +        default = "nogroup";

Don't use `nogroup`.
