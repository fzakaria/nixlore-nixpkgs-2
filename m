From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/hadoop: module and package improvements
Date: Fri, 11 Mar 2022 09:12:10 +0000
Message-ID: <154004.rc824522129@nixpkgs.nixlore.dev>
In-Reply-To: <154004.rc824397010@nixpkgs.nixlore.dev>
References: <154004@nixpkgs.nixlore.dev> <154004.rc824397010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154004#discussion_r824522129
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/hadoop/hdfs.nix b/nixos/modules/services/cluster/hadoop/hdfs.nix
> @@ -1,191 +1,191 @@
> [...]
> +      ];
> +    };
> +    extraEnv = mkOption{
> +      type = with types; attrsOf str;
> +      default = {};
> +      description = "Extra environment variables for ${serviceName}";
> +    };
> +  } // (if firewallOption then {

Fixed the two occurrences I found. Anything else?
