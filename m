From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdhomerun-config-gui: init at 20200521
Date: Thu, 30 Jul 2020 21:40:03 +0000
Message-ID: <94254.rc463286994@nixpkgs.nixlore.dev>
In-Reply-To: <94254.patch.4c51b2d667eb@nixpkgs.nixlore.dev>
References: <94254@nixpkgs.nixlore.dev> <94254.patch.4c51b2d667eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94254#discussion_r463286994
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20399,6 +20399,8 @@ in
>  
>    hactool = callPackage ../tools/compression/hactool { };
>  
> +  hdhomerun_config_gui = callPackage ../applications/video/hdhomerun_config_gui { };

I'd suggest
```suggestion
  hdhomerun-config-gui = callPackage ../applications/video/hdhomerun-config-gui { };  
```
even through the binary is using `_`. Using `-` is a bit more idiomatic in package names.
