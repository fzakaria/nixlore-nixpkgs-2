From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/modules: Add timetagger service
Date: Mon, 21 Aug 2023 06:16:45 +0000
Message-ID: <250356.rc1299654144@nixpkgs.nixlore.dev>
In-Reply-To: <250356.rc1299510697@nixpkgs.nixlore.dev>
References: <250356@nixpkgs.nixlore.dev> <250356.rc1299510697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250356#discussion_r1299654144
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/timetagger.nix b/nixos/modules/services/web-apps/timetagger.nix
> @@ -0,0 +1,79 @@
> [...]
> +      ];
> +      serviceConfig = {
> +        Type = "simple";
> +        User = cfg.user;
> +        Group = cfg.group;
> +        RuntimeDirectory = "timetagger";
> +        CacheDirectory = "timetagger";
> +        RuntimeDirectoryPreserve = true;

What do you suggest instead?
