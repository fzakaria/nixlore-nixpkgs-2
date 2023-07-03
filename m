From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prettierd: init at 0.23.4
Date: Mon, 03 Jul 2023 20:15:19 +0000
Message-ID: <241339.rc1251252965@nixpkgs.nixlore.dev>
In-Reply-To: <241339.patch.81bc889cc3ac@nixpkgs.nixlore.dev>
References: <241339@nixpkgs.nixlore.dev> <241339.patch.81bc889cc3ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241339#discussion_r1251252965
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3696,6 +3696,8 @@ with pkgs;
>  
>    platformsh = callPackage ../misc/platformsh { };
>  
> +  prettierd = callPackage ../development/tools/prettierd { };

Line 11594 might be more appropriate.
