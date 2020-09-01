From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpdscheduler: init at 1.0.0, nixos/mpdscheduler: init
Date: Tue, 01 Sep 2020 10:28:10 +0000
Message-ID: <96838.rc481037485@nixpkgs.nixlore.dev>
In-Reply-To: <96838.rc480359927@nixpkgs.nixlore.dev>
References: <96838@nixpkgs.nixlore.dev> <96838.rc480359927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96838#discussion_r481037485
X-GitHub-Login: aanderse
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

> types.ints.between lowest highest
    An integer between lowest and highest (both inclusive). Useful for creating types like types.port. 

See NixOS manual for reference.
