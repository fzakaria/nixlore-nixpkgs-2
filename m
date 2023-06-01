From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atuin: requires postgres
Date: Thu, 01 Jun 2023 19:29:18 +0000
Message-ID: <235364.rc1213590446@nixpkgs.nixlore.dev>
In-Reply-To: <235364.patch.097821c67231@nixpkgs.nixlore.dev>
References: <235364@nixpkgs.nixlore.dev> <235364.patch.097821c67231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235364#discussion_r1213590446
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/atuin.nix b/nixos/modules/services/misc/atuin.nix
> @@ -87,6 +88,5 @@ in
>      };
>  
>      networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.port ];
> -

Try not to pollute style changes with functional changes. There is an RFC for that.
