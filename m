From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-sachet: init at 0.3.1
Date: Mon, 15 Aug 2022 04:09:27 +0000
Message-ID: <129753.rc945414097@nixpkgs.nixlore.dev>
In-Reply-To: <129753.rc678903575@nixpkgs.nixlore.dev>
References: <129753@nixpkgs.nixlore.dev> <129753.rc678903575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129753#discussion_r945414097
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/sachet.nix b/nixos/modules/services/monitoring/prometheus/sachet.nix
> @@ -0,0 +1,79 @@
> [...]
> +        default = null;
> +        example = literalExample ''
> +          {
> +            providers = {
> +              twilio = {
> +                account_sid = "aCb3bbaacc554b";
> +                auth_token = "4736473aaabbcc66";
> +              };

I've homebrewed a way with envsubst that seems to work.
