From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: Move options into now freeForm extraOptions
Date: Fri, 29 Dec 2023 08:31:32 +0000
Message-ID: <212430.rc1438090195@nixpkgs.nixlore.dev>
In-Reply-To: <212430.rc1437841174@nixpkgs.nixlore.dev>
References: <212430@nixpkgs.nixlore.dev> <212430.rc1437841174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212430#discussion_r1438090195
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -608,30 +540,111 @@ in {
> [...]
> +              Force Nextcloud to always use HTTP or HTTPS i.e. for link generation.
> +              Nextcloud uses the currently used protocol by default, but when
> +              behind a reverse-proxy, it may use `http` for everything although
> +              Nextcloud may be served via HTTPS.
> +            '';
> +          };
> +          default_phone_region = mkOption {
> +            default = "";

As it doesn't seem to have a default, this seems correct to me now.
