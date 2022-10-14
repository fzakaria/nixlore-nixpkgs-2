From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayqt, qtgreet: init
Date: Fri, 14 Oct 2022 15:51:42 +0000
Message-ID: <195371.rc995906237@nixpkgs.nixlore.dev>
In-Reply-To: <195371.rc994067964@nixpkgs.nixlore.dev>
References: <195371@nixpkgs.nixlore.dev> <195371.rc994067964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195371#discussion_r995906237
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
> @@ -203,6 +203,8 @@ in (kdeFrameworks // plasmaMobileGear // plasma5 // plasma5.thirdParty // kdeGea
>  
>    qtforkawesome = callPackage ../development/libraries/qtforkawesome { };
>  
> +  qtgreet = callPackage ../os-specific/linux/qtgreet/default.nix { };

> Good to know. I will move them for a more appropriate place.

Great! I support that. But I think it's better to follow convention now and handle changing the convention in another PR.

> You are not understanding the point here.

Sorry if I wasn't clear, this is in response to `meta.platforms`, not the file location.
