From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: add google oauth2 config
Date: Sat, 03 Apr 2021 14:32:51 +0000
Message-ID: <118395.rc606671316@nixpkgs.nixlore.dev>
In-Reply-To: <118395.rc606659032@nixpkgs.nixlore.dev>
References: <118395@nixpkgs.nixlore.dev> <118395.rc606659032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118395#discussion_r606671316
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
> @@ -528,23 +532,57 @@ in {
> [...]
> +          type = types.bool;
> +        };
> +        clientId = mkOption {
> +          description = "Google OAuth2 client ID.";
> +          default = "";
> +          type = types.str;
> +        };
> +        clientSecret = mkOption {

That's great. Thank you!
