From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/gitea: update service configuration
Date: Tue, 04 Aug 2020 08:44:57 +0000
Message-ID: <94291.rc464896584@nixpkgs.nixlore.dev>
In-Reply-To: <94291.rc464395638@nixpkgs.nixlore.dev>
References: <94291@nixpkgs.nixlore.dev> <94291.rc464395638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94291#discussion_r464896584
X-GitHub-Login: Izorkin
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

I have DNAT rule written on my router. Forwards from port 2222 to port 22. Don't need to change anything on the server.
