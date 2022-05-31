From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lokinet: init at 0.9.9
Date: Tue, 31 May 2022 19:51:30 +0000
Message-ID: <175335.rc886075464@nixpkgs.nixlore.dev>
In-Reply-To: <175335.rc885719399@nixpkgs.nixlore.dev>
References: <175335@nixpkgs.nixlore.dev> <175335.rc885719399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175335#discussion_r886075464
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/lokinet.nix b/nixos/modules/services/networking/lokinet.nix
> @@ -0,0 +1,144 @@
> [...]
> +          freeformType = settingsFormat.type;
> +
> +          options = {
> +            dns = {
> +              bind = mkOption {
> +                type = str;
> +                default = "127.3.2.1";
> +                example = "127.3.2.1";

example should be a different value from default. If you have a better example go ahead, otherwise that line should be dropped.
