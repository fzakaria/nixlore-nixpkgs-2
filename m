From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bsp-layout: init at unstable-2021-05-10
Date: Sun, 30 May 2021 02:03:30 +0000
Message-ID: <124878.rc642006166@nixpkgs.nixlore.dev>
In-Reply-To: <124878.patch.c844ab7eff23@nixpkgs.nixlore.dev>
References: <124878@nixpkgs.nixlore.dev> <124878.patch.c844ab7eff23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124878#discussion_r642006166
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31695,4 +31695,6 @@ in
>    xcolor = callPackage ../tools/graphics/xcolor { };
>  
>    zktree = callPackage ../applications/misc/zktree {};
> +
> +  bsp-layout = callPackage ../tools/misc/bsp-layout {};

Please sort this into a fitting category and sort there alphabetically.
