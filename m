From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stage-1-systemd: Implement job scripts
Date: Mon, 04 Apr 2022 10:13:46 +0000
Message-ID: <167153.rc841577913@nixpkgs.nixlore.dev>
In-Reply-To: <167153.rc841564899@nixpkgs.nixlore.dev>
References: <167153@nixpkgs.nixlore.dev> <167153.rc841564899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167153#discussion_r841577913
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -378,7 +379,7 @@ in {
>  
>          # so NSS can look up usernames
>          "${pkgs.glibc}/lib/libnss_files.so"
> -      ];
> +      ] ++ jobScripts;

Yeah, adding an option for that later would be useful but somebody has to implement the backend stuff first :(
