From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-zfs: init at 2.0
Date: Fri, 15 Jul 2022 15:46:33 +0000
Message-ID: <181596.rc922293545@nixpkgs.nixlore.dev>
In-Reply-To: <181596.patch.d4a98a764959@nixpkgs.nixlore.dev>
References: <181596@nixpkgs.nixlore.dev> <181596.patch.d4a98a764959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181596#discussion_r922293545
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35669,6 +35669,8 @@ with pkgs;
>  
>    check-uptime = callPackage ../servers/monitoring/plugins/uptime.nix { };
>  
> +  check-zfs = callPackage ../servers/monitoring/plugins/zfs.nix { };

If this is a Nagios plugin, it should be added to `servers/monitoring/nagios/plugins`.
