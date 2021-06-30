From: "hrhino" <hrhino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrdc: add option to specify a log file location
Date: Wed, 30 Jun 2021 13:04:01 +0000
Message-ID: <100986.rc661452524@nixpkgs.nixlore.dev>
In-Reply-To: <100986.patch.c060c9668ecd@nixpkgs.nixlore.dev>
References: <100986@nixpkgs.nixlore.dev> <100986.patch.c060c9668ecd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100986#discussion_r661452524
X-GitHub-Login: hrhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/xrdp.nix b/nixos/modules/services/networking/xrdp.nix
> @@ -91,6 +91,15 @@ in
> [...]
>        };
>  
> +      logFile = mkOption {
> +        type = types.str;
> +        default = "/dev/null";
> +        example = "/var/log/xrdp-sesman.log";
> +        description = ''
> +          location for xrdp to write its logs

could be something more like "Location where xrdp writes its logs." with capitals/period but
