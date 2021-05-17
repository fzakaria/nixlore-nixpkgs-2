From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] paperless-ng: init at 1.4.5
Date: Mon, 17 May 2021 21:42:43 +0000
Message-ID: <123046.rc633887724@nixpkgs.nixlore.dev>
In-Reply-To: <123046.rc633875884@nixpkgs.nixlore.dev>
References: <123046@nixpkgs.nixlore.dev> <123046.rc633875884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123046#discussion_r633887724
X-GitHub-Login: erikarvstedt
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

`false` is the default, there's no need to set it. The purpose of the comment is to explain why `true` is not used.
