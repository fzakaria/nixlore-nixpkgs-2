From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] paperless-ng: init at 1.4.5
Date: Tue, 18 May 2021 19:01:36 +0000
Message-ID: <123046.rc634670932@nixpkgs.nixlore.dev>
In-Reply-To: <123046.rc633875701@nixpkgs.nixlore.dev>
References: <123046@nixpkgs.nixlore.dev> <123046.rc633875701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123046#discussion_r634670932
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless-ng.nix b/nixos/modules/services/misc/paperless-ng.nix
> @@ -0,0 +1,251 @@
> [...]
> +    ];
> +    BindPaths = [
> +      cfg.consumptionDir
> +      cfg.dataDir
> +      cfg.mediaDir
> +    ];
> +    CapabilityBoundingSet = "";
> +    # ProtectClock adds DeviceAllow=char-rtc r

Sidenote: I just found it again; most of this config is copied from `nixos/modules/services/networking/biboumi.nix`.
