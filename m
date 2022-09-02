From: "wader" <wader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fq: 0.0.8 -> 0.0.9
Date: Fri, 02 Sep 2022 20:10:47 +0000
Message-ID: <188658.rc961976280@nixpkgs.nixlore.dev>
In-Reply-To: <188658.patch.2b07535b0633@nixpkgs.nixlore.dev>
References: <188658@nixpkgs.nixlore.dev> <188658.patch.2b07535b0633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188658#discussion_r961976280
X-GitHub-Login: wader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fq/default.nix b/pkgs/development/tools/fq/default.nix
> @@ -7,16 +7,16 @@
> [...]
> -    sha256 = "sha256-9ABlfA7osM1bYMwNy/pQyb32uJbwZry3s3iGHBXiQHQ=";
> +    sha256 = "sha256-tKJ07CNyiL2z/FYd8K3Iurif2hmdHKcNClV3odR2c64=";
>    };
>  
> -  vendorSha256 = "sha256-GDhaeR26MXWR23yVy4kjo/mIUR3vezEs8twjoRgzbwU=";
> +  vendorSha256 = "sha256-v4bpShw78hJE4KupE1VhbbUYmQftwpRmQ67Nuw+HAZU=";
>  
>    ldflags = [

@siraben Hey,  i think `-X main.version=${version}"` can be dropped now
