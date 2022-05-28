From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreddit: 0.22.7 -> 0.22.9
Date: Sat, 28 May 2022 15:17:33 +0000
Message-ID: <173843.rc884146696@nixpkgs.nixlore.dev>
In-Reply-To: <173843.rc884109237@nixpkgs.nixlore.dev>
References: <173843@nixpkgs.nixlore.dev> <173843.rc884109237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173843#discussion_r884146696
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/libreddit.nix b/nixos/modules/services/misc/libreddit.nix
> @@ -56,6 +56,26 @@ in
>            AmbientCapabilities = lib.mkIf (cfg.port < 1024) [ "CAP_NET_BIND_SERVICE" ];
>            Restart = "on-failure";
>            RestartSec = "2s";
> +          DeviceAllow = "";
> +          LockPersonality = "yes";

also change that for all other options
