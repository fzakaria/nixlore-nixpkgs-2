From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quantlib: init at 1.29
Date: Fri, 27 Jan 2023 01:19:57 +0000
Message-ID: <212755.rc1088498055@nixpkgs.nixlore.dev>
In-Reply-To: <212755.patch.5696ea6444bd@nixpkgs.nixlore.dev>
References: <212755@nixpkgs.nixlore.dev> <212755.patch.5696ea6444bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212755#discussion_r1088498055
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35256,6 +35256,8 @@ with pkgs;
>  
>    quantumminigolf = callPackage ../games/quantumminigolf { };
>  
> +  quantlib = callPackage ../development/libraries/quantlib { };

please put this under `### DEVELOPMENT / LIBRARIES`
