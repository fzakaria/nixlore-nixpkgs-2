From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expidus.file-manager: init at 0.1.2
Date: Sat, 17 Jun 2023 02:18:33 +0000
Message-ID: <237660.rc1232931467@nixpkgs.nixlore.dev>
In-Reply-To: <237660.rc1232132388@nixpkgs.nixlore.dev>
References: <237660@nixpkgs.nixlore.dev> <237660.rc1232132388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237660#discussion_r1232931467
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -37554,6 +37554,8 @@ with pkgs;
>  
>    enlightenment = recurseIntoAttrs (callPackage ../desktops/enlightenment { });
>  
> +  expidus = callPackage ../desktops/expidus {};

Done
