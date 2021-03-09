From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kindlegen: remove the package (closes #96439)
Date: Tue, 09 Mar 2021 07:58:40 +0000
Message-ID: <115483.rc590045052@nixpkgs.nixlore.dev>
In-Reply-To: <115483.patch.5ae6e17795f7@nixpkgs.nixlore.dev>
References: <115483@nixpkgs.nixlore.dev> <115483.patch.5ae6e17795f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115483#discussion_r590045052
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5953,8 +5951,6 @@ in
>  
>    jump = callPackage ../tools/system/jump {};
>  
> -  kindlegen = callPackage ../tools/typesetting/kindlegen { };

Can you add kindlegen to `pkgs/top-level/aliases.nix`?
