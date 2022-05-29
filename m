From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grafana-mimir: 2.0.0 -> 2.1.0
Date: Sun, 29 May 2022 04:20:57 +0000
Message-ID: <175189.rc884208157@nixpkgs.nixlore.dev>
In-Reply-To: <175189.patch.373739ea4133@nixpkgs.nixlore.dev>
References: <175189@nixpkgs.nixlore.dev> <175189.patch.373739ea4133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175189#discussion_r884208157
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/mimir.nix b/nixos/modules/services/monitoring/mimir.nix
> @@ -56,6 +56,7 @@ in {
>          ProtectSystem = "full";
>          DevicePolicy = "closed";
>          NoNewPrivileges = true;
> +        WorkingDirectory = "/var/lib/mimir";

Out of curiosity why did you need this ?
