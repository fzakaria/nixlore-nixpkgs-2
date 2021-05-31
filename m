From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Mon, 31 May 2021 16:48:25 +0000
Message-ID: <124055.rc642598994@nixpkgs.nixlore.dev>
In-Reply-To: <124055.rc642206728@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.rc642206728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r642598994
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
> @@ -62,7 +62,7 @@ in rec {
>    ];
>  
>    mkYarnModules = {
> -    name, # safe name and version, e.g. testcompany-one-modules-1.0.0
> +    name ? "${pname}-${version}", # safe name and version, e.g. testcompany-one-modules-1.0.0

It is :)
