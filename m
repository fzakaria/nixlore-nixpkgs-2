From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-pve-exporter: init at 2.2.2
Date: Wed, 02 Mar 2022 14:07:19 +0000
Message-ID: <159986.rc817723394@nixpkgs.nixlore.dev>
In-Reply-To: <159986.r897618872@nixpkgs.nixlore.dev>
References: <159986@nixpkgs.nixlore.dev> <159986.r897618872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159986#discussion_r817723394
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6380,6 +6380,8 @@ in {
>  
>    prometheus-flask-exporter = callPackage ../development/python-modules/prometheus-flask-exporter { };
>  
> +  prometheus-pve-exporter = callPackage ../development/python-modules/prometheus-pve-exporter { };

If we don't add the package to pythonPackages we have more freedom in patching. Also I don't think it will be a dependency of something in the future.
