From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Thu, 15 Dec 2022 11:32:19 +0000
Message-ID: <192285.rc1049529996@nixpkgs.nixlore.dev>
In-Reply-To: <192285.rc1049101579@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.rc1049101579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r1049529996
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
> @@ -0,0 +1,1029 @@
> [...]
> +              };
> +            };
> +
> +            ":tzdata" = {
> +              ":data_dir" = mkOption {
> +                type = absolutePath;
> +                internal = true;
> +                default = "${cfg.stateDir}/elixir_tzdata_data";

You are right. I’ll use `CacheDirectory` for this.
