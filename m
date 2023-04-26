From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fusesoc: init at 1.12.0
Date: Wed, 26 Apr 2023 23:13:19 +0000
Message-ID: <215001.rc1178480201@nixpkgs.nixlore.dev>
In-Reply-To: <215001.patch.1ff224888583@nixpkgs.nixlore.dev>
References: <215001@nixpkgs.nixlore.dev> <215001.patch.1ff224888583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215001#discussion_r1178480201
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2226,6 +2226,8 @@ with pkgs;
>  
>    fuse-emulator = callPackage ../applications/emulators/fuse-emulator { };
>  
> +  fusesoc = python3Packages.callPackage ../development/python-modules/fusesoc { };

This should be moved out of python-modules
