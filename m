From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] vsketch: init at 1.0.0-alpha.0
Date: Sat, 06 Aug 2022 03:18:30 +0000
Message-ID: <178901.rc939473738@nixpkgs.nixlore.dev>
In-Reply-To: <178901.patch.8103ce90153b@nixpkgs.nixlore.dev>
References: <178901@nixpkgs.nixlore.dev> <178901.patch.8103ce90153b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178901#discussion_r939473738
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11095,8 +11101,12 @@ in {
>  
>    vpk = callPackage ../development/python-modules/vpk { };
>  
> +  vpype = callPackage ../applications/graphics/vpype { };

python modules should be in `pkgs/development/python-modules/`
