From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/antennas: add service
Date: Wed, 03 Nov 2021 11:27:10 +0000
Message-ID: <139286.rc741845964@nixpkgs.nixlore.dev>
In-Reply-To: <139286.patch.9abd378c7e57@nixpkgs.nixlore.dev>
References: <139286@nixpkgs.nixlore.dev> <139286.patch.9abd378c7e57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139286#discussion_r741845964
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/antennas.nix b/nixos/modules/services/networking/antennas.nix
> @@ -0,0 +1,80 @@
> [...]
> +        TVHEADEND_URL = cfg.tvheadendUrl;
> +        ANTENNAS_URL = cfg.antennasUrl;
> +        TUNER_COUNT = toString cfg.tunerCount;
> +        DEVICE_UUID = cfg.deviceUUID;
> +      };
> +
> +      serviceConfig = {
> +         ExecStart    = "${pkgs.antennas}/bin/antennas";

Extra leading space.
