From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/gitea: update service configuration
Date: Tue, 04 Aug 2020 08:02:09 +0000
Message-ID: <94291.rc464871989@nixpkgs.nixlore.dev>
In-Reply-To: <94291.rc464395638@nixpkgs.nixlore.dev>
References: <94291@nixpkgs.nixlore.dev> <94291.rc464395638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94291#discussion_r464871989
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -162,6 +162,44 @@ in
> [...]
> +        backupDir = mkOption {
> +          type = types.str;
> +          default = "${cfg.stateDir}/dump";
> +          description = "Path to the dump files.";
> +        };
> +      };
> +
> +      ssh = {

How does `NAT` changes anything about the way the port is used? Is port forwarding not required anyway?
