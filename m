From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Support Raspberry Pi 4 (8 GB)
Date: Wed, 10 Jun 2020 20:02:05 +0000
Message-ID: <89717.rc438376318@nixpkgs.nixlore.dev>
In-Reply-To: <89717.patch.cd0cfb2ed135@nixpkgs.nixlore.dev>
References: <89717@nixpkgs.nixlore.dev> <89717.patch.cd0cfb2ed135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89717#discussion_r438376318
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/raspberrypi/tools.nix b/pkgs/os-specific/linux/firmware/raspberrypi/tools.nix
> @@ -2,13 +2,13 @@
> [...]
>      repo = "userland";
> -    rev = "de4a7f2e3c391e2d3bc76af31864270e7802d9ac";
> -    sha256 = "0w96xa98ngdk9m6wv185w8waa7wm2hkn2bhxz52zd477hchzrxlg";
> +    rev = "f97b1af1b3e653f9da2c1a3643479bfd469e3b74";
> +    sha256 = "1r7n05rv96hqjq0rn0qzchmfqs0j7vh3p8jalgh66s6l0vms5mwy";
>    };
>  
>    patches = [ ./tools-dont-install-sysv-init-scripts.patch ];

This is not needed anymore. It can be removed entirely, as the thing it patches has been removed from the repo.
