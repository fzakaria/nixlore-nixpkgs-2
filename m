From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-containers: add restartIfChanged option
Date: Thu, 12 Oct 2023 01:57:00 +0000
Message-ID: <260291.rc1355955543@nixpkgs.nixlore.dev>
In-Reply-To: <260291.rc1355938489@nixpkgs.nixlore.dev>
References: <260291@nixpkgs.nixlore.dev> <260291.rc1355938489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260291#discussion_r1355955543
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -649,6 +649,14 @@ in
>                '';
>              };
>  
> +            restartIfChanged = mkOption {
> +              type = types.bool;
> +              default = true;
> +              description = lib.mdDoc ''
> +                Whether auto-started containers are restarted on rebuild.

SGTM
