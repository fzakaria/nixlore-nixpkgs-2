From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-sachet: init at 0.3.1
Date: Tue, 23 Aug 2022 03:38:17 +0000
Message-ID: <129753.rc952119876@nixpkgs.nixlore.dev>
In-Reply-To: <129753.rc952115297@nixpkgs.nixlore.dev>
References: <129753@nixpkgs.nixlore.dev> <129753.rc952115297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129753#discussion_r952119876
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/sachet.nix b/nixos/modules/services/monitoring/prometheus/sachet.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +      address = mkOption {
> +        type = types.str;
> +        default = "localhost";
> +        description = ''
> +          The address Sachet will listen to.
> +        '';
> +      };

address and port are actually used together and sandro told me to prefer this naming scheme.
