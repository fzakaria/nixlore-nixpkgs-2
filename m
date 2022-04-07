From: "CameronNemo" <CameronNemo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/envoy: init
Date: Thu, 07 Apr 2022 14:44:16 +0000
Message-ID: <166894.rc845222884@nixpkgs.nixlore.dev>
In-Reply-To: <166894.rc843407692@nixpkgs.nixlore.dev>
References: <166894@nixpkgs.nixlore.dev> <166894.rc843407692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166894#discussion_r845222884
X-GitHub-Login: CameronNemo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/envoy.nix b/nixos/modules/services/networking/envoy.nix
> @@ -0,0 +1,84 @@
> [...]
> +        AmbientCapabilities = "CAP_NET_BIND_SERVICE";
> +        CapabilityBoundingSet = "CAP_NET_BIND_SERVICE";
> +        RestrictAddressFamilies = "AF_UNIX AF_INET AF_INET6 AF_NETLINK AF_XDP";
> +        SystemCallArchitectures = "native";
> +        LockPersonality = true;
> +        RestrictNamespaces = true;
> +        RestrictRealtime = true;
> +        PrivateUsers = true;

alright made that change.
