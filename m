From: "AberDerBart" <AberDerBart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpdscheduler: init at 1.0.0, nixos/mpdscheduler: init
Date: Tue, 01 Sep 2020 07:07:56 +0000
Message-ID: <96838.rc480901400@nixpkgs.nixlore.dev>
In-Reply-To: <96838.rc480354979@nixpkgs.nixlore.dev>
References: <96838@nixpkgs.nixlore.dev> <96838.rc480354979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96838#discussion_r480901400
X-GitHub-Login: AberDerBart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpdscheduler.nix b/nixos/modules/services/audio/mpdscheduler.nix
> @@ -0,0 +1,59 @@
> [...]
> +    host = mkOption {
> +      type = types.str;
> +      description = "the mpd host to connect to";
> +      default = "localhost";
> +      example = "mpdHost.local";
> +    };
> +    port = mkOption {
> +      type = types.int;

Nice, thanks. I pushed an update.
