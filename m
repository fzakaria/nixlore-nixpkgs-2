From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netdata: Disable PrivateTmp setting for Netdata service
Date: Fri, 18 Jun 2021 18:07:41 +0000
Message-ID: <127382.rc654603545@nixpkgs.nixlore.dev>
In-Reply-To: <127382@nixpkgs.nixlore.dev>
References: <127382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127382#discussion_r654603545
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -203,7 +203,7 @@ in {
>          # Sandboxing
>          ProtectSystem = "full";
>          ProtectHome = "read-only";
> -        PrivateTmp = true;
> +        PrivateTmp = false;

Please add a comment why this needs to be false.
