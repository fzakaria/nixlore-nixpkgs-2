From: "kradalby" <kradalby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add headscale module
Date: Sat, 29 Jan 2022 16:58:20 +0000
Message-ID: <157046.rc795074914@nixpkgs.nixlore.dev>
In-Reply-To: <157046.rc795073788@nixpkgs.nixlore.dev>
References: <157046@nixpkgs.nixlore.dev> <157046.rc795073788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157046#discussion_r795074914
X-GitHub-Login: kradalby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -0,0 +1,472 @@
> [...]
> +        Type = "simple";
> +        User = cfg.user;
> +        Group = cfg.group;
> +
> +        # Hardening options
> +        RuntimeDirectory = "headscale";
> +        # Allow headscale group access so users can be added and use the CLI.
> +        RuntimeDirectoryMode = "0700";

Yes make sense 🤦 , I think being ill has fogged my brain a bit, apologies.
