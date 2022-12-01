From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/octoprint: add openFirewall option
Date: Thu, 01 Dec 2022 15:55:26 +0000
Message-ID: <201052.rc1037289683@nixpkgs.nixlore.dev>
In-Reply-To: <201052.rc1037124354@nixpkgs.nixlore.dev>
References: <201052@nixpkgs.nixlore.dev> <201052.rc1037124354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201052#discussion_r1037289683
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/octoprint.nix b/nixos/modules/services/misc/octoprint.nix
> @@ -128,6 +134,8 @@ in
>        };
>      };
>  
> +    networking.firewall = mkIf cfg.openFirewall {

the CI error seems weird to me. Any idea? I applied your suggestions and rebased.
