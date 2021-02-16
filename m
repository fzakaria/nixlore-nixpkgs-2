From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starboard-octant-plugin: 0.9.1 -> 0.9.2
Date: Tue, 16 Feb 2021 07:38:25 +0000
Message-ID: <113191.rc576604227@nixpkgs.nixlore.dev>
In-Reply-To: <113191.rc576593040@nixpkgs.nixlore.dev>
References: <113191@nixpkgs.nixlore.dev> <113191.rc576593040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113191#discussion_r576604227
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/octant/plugins/starboard-octant-plugin.nix b/pkgs/applications/networking/cluster/octant/plugins/starboard-octant-plugin.nix
> @@ -2,16 +2,16 @@
> [...]
> -    sha256 = "sha256-u+yxAGVVFsZpiexToNDUfQATsYOkKWHkYF9roK0OInY=";
> +    sha256 = "sha256-wis2ECCVXQeD7GiCMJQai+wDM8QJ1j5dPnE5O/I3wpM=";
>    };
>  
> -  vendorSha256 = "sha256-c5sel3xs4npTENqRQu8d9hUOK1OFQodF3M0ZpUpr1po=";
> +  vendorSha256 = "sha256-T0wDbAl5GXphZIBrM36OwRCojnJ/cbXNqsjtCzUDZ6s=";
>  
>    buildFlagsArray = [ "-ldflags=" "-s" "-w" ];

Wont that change still have https://github.com/jtojnar/nixpkgs-hammering/ complain?
