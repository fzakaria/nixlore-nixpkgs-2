From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] img-cat: init at 1.2.0
Date: Thu, 26 Nov 2020 02:04:32 +0000
Message-ID: <101937.rc530732252@nixpkgs.nixlore.dev>
In-Reply-To: <101937.patch.ff7f34e7bf59@nixpkgs.nixlore.dev>
References: <101937@nixpkgs.nixlore.dev> <101937.patch.ff7f34e7bf59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101937#discussion_r530732252
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21862,6 +21862,8 @@ in
>  
>    imgcat = callPackage ../applications/graphics/imgcat { };
>  
> +  img-cat = callPackage ../applications/graphics/img-cat { };

I don't like that they are named the same. This could cause confusion. Maybe someone else can say something about this?
