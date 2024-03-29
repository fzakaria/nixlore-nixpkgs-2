From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netbird-server: init module
Date: Fri, 29 Mar 2024 13:51:56 +0000
Message-ID: <247118.rc1544541242@nixpkgs.nixlore.dev>
In-Reply-To: <247118.rc1544460920@nixpkgs.nixlore.dev>
References: <247118@nixpkgs.nixlore.dev> <247118.rc1544460920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247118#discussion_r1544541242
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/dashboard.nix b/nixos/modules/services/networking/netbird/dashboard.nix
> @@ -0,0 +1,175 @@
> [...]
> +    ;
> +
> +  toStringEnv = value: if isBool value then boolToString value else toString value;
> +
> +  cfg = config.services.netbird.server.dashboard;
> +
> +  # The derivation containing the templated dashboard
> +  finalDrv =

Yes, it is available as `services.netbird.server.dashboard.finalDrv` now
