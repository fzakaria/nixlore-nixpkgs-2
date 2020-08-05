From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/gitea: update service configuration
Date: Wed, 05 Aug 2020 08:11:40 +0000
Message-ID: <94291.rc465551514@nixpkgs.nixlore.dev>
In-Reply-To: <94291.rc464395638@nixpkgs.nixlore.dev>
References: <94291@nixpkgs.nixlore.dev> <94291.rc464395638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94291#discussion_r465551514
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

Ok. I improved the explanation: https://github.com/NixOS/nixpkgs/pull/94291/files#r465550727
because this is due to port forwarding and not NAT. Even with NAT the external port and internal port could match.
