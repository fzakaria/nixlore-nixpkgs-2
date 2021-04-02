From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: add socket configuration option
Date: Fri, 02 Apr 2021 20:07:05 +0000
Message-ID: <117941.rc606398644@nixpkgs.nixlore.dev>
In-Reply-To: <117941.patch.c1625974651b@nixpkgs.nixlore.dev>
References: <117941@nixpkgs.nixlore.dev> <117941.patch.c1625974651b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117941#discussion_r606398644
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
> @@ -622,6 +629,8 @@ in {
>        serviceConfig = {
>          WorkingDirectory = cfg.dataDir;
>          User = "grafana";
> +        RuntimeDirectory = "grafana";

What is stored in grafanas runtime directory, or what's the reason for adding this?
