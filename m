From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frece: init at 1.0.6
Date: Sun, 03 Jul 2022 13:57:56 +0000
Message-ID: <179939.rc912491415@nixpkgs.nixlore.dev>
In-Reply-To: <179939.rc912424795@nixpkgs.nixlore.dev>
References: <179939@nixpkgs.nixlore.dev> <179939.rc912424795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179939#discussion_r912491415
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3700,6 +3700,8 @@ with pkgs;
>  
>    frangipanni = callPackage ../tools/text/frangipanni { };
>  
> +  frece = callPackage ../tools/text/frece { };

Yeah... I was wondering where would be the ideal place for it. `development/tools/frece` maybe?
