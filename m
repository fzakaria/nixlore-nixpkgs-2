From: "AberDerBart" <AberDerBart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpdscheduler: init at 1.0.0, nixos/mpdscheduler: init
Date: Tue, 01 Sep 2020 06:58:07 +0000
Message-ID: <96838.rc480894064@nixpkgs.nixlore.dev>
In-Reply-To: <96838.rc480359927@nixpkgs.nixlore.dev>
References: <96838@nixpkgs.nixlore.dev> <96838.rc480359927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96838#discussion_r480894064
X-GitHub-Login: AberDerBart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpdscheduler.nix b/nixos/modules/services/audio/mpdscheduler.nix
> @@ -0,0 +1,59 @@
> [...]
> +    };
> +    fadeTime = mkOption {
> +      type = types.int;
> +      default = 30;
> +      description = "alarm/sleep fade time in seconds";
> +      example = 15;
> +    };
> +    maxVolume = mkOption {

technically, you could wake at 0% as well, so i would prefer between 0 and 100.

How can you specify a range? (This is my first module)
