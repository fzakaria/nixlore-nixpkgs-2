From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lilypond-unstable: init at 2.23.11
Date: Sat, 06 Aug 2022 17:03:35 +0000
Message-ID: <184327.rc939551359@nixpkgs.nixlore.dev>
In-Reply-To: <184327.rc939545688@nixpkgs.nixlore.dev>
References: <184327@nixpkgs.nixlore.dev> <184327.rc939545688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184327#discussion_r939551359
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34952,6 +34952,8 @@ with pkgs;
>  
>    lilypond = callPackage ../misc/lilypond { guile = guile_1_8; };
>  
> +  lilypond-unstable = callPackage ../misc/lilypond/unstable.nix { };
> +

updated the suggestion with a dirty but confirmed solution...
