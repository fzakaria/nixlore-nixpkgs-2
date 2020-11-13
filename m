From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/57] treewide: Qt5.X -> Qt5.15 (when possible)
Date: Fri, 13 Nov 2020 11:30:17 +0000
Message-ID: <102840.rc522893308@nixpkgs.nixlore.dev>
In-Reply-To: <102840.patch.8b0dee1dc67e@nixpkgs.nixlore.dev>
References: <102840@nixpkgs.nixlore.dev> <102840.patch.8b0dee1dc67e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102840#discussion_r522893308
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15413,6 +15419,8 @@ in
>  
>      qca-qt5 = callPackage ../development/libraries/qca-qt5 { };
>  
> +    qcsxcad = callPackage ../applications/science/electronics/qcsxcad { };

Isn't this an application?
