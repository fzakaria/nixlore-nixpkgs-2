From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] paperless-ng: init at 1.4.5
Date: Mon, 17 May 2021 21:46:31 +0000
Message-ID: <123046.rc633889342@nixpkgs.nixlore.dev>
In-Reply-To: <123046.rc633875884@nixpkgs.nixlore.dev>
References: <123046@nixpkgs.nixlore.dev> <123046.rc633875884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123046#discussion_r633889342
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless-ng.nix b/nixos/modules/services/misc/paperless-ng.nix
> @@ -0,0 +1,251 @@
> [...]
> +    DeviceAllow = "";
> +    LockPersonality = true;
> +    MemoryDenyWriteExecute = true;
> +    NoNewPrivileges = true;
> +    PrivateDevices = true;
> +    PrivateMounts = true;
> +    # Needs to connect to redis
> +    # PrivateNetwork = true;

Yeah, there is just no need to comment it. Just make it explicit.
