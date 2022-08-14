From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-sachet: init at 0.3.1
Date: Sun, 14 Aug 2022 17:34:48 +0000
Message-ID: <129753.rc945321363@nixpkgs.nixlore.dev>
In-Reply-To: <129753.rc678903575@nixpkgs.nixlore.dev>
References: <129753@nixpkgs.nixlore.dev> <129753.rc678903575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129753#discussion_r945321363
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

Hey, I'd like to revisit this PR. Unfortunately the configuration file has no way to specify the use of any environment variable. As such I don't see how I can avoid doing this.
