From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/loki: add `package` option
Date: Thu, 30 Mar 2023 06:38:41 +0000
Message-ID: <223754.rc1152797286@nixpkgs.nixlore.dev>
In-Reply-To: <223754.rc1152770624@nixpkgs.nixlore.dev>
References: <223754@nixpkgs.nixlore.dev> <223754.rc1152770624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223754#discussion_r1152797286
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/loki.nix b/nixos/modules/services/monitoring/loki.nix
> @@ -22,6 +22,8 @@ in {
>        '';
>      };
>  
> +    package = lib.mkPackageOptionMD pkgs "grafana-loki" { };

oops, you are right.
