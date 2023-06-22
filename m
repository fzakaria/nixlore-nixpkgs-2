From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ory-hydra: init at 2.0.3
Date: Thu, 22 Jun 2023 17:14:45 +0000
Message-ID: <222162.rc1238819677@nixpkgs.nixlore.dev>
In-Reply-To: <222162.rc1233118925@nixpkgs.nixlore.dev>
References: <222162@nixpkgs.nixlore.dev> <222162.rc1233118925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222162#discussion_r1238819677
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -39645,4 +39645,6 @@ with pkgs;
>    udict = callPackage ../applications/misc/udict { };
>  
>    duden = callPackage ../applications/misc/duden { };
> +
> +  ory-hydra = callPackage ../servers/ory-hydra { };

roughly alphabetically, near the nearest match

in vim `^  or` to find one

doing that reduces the possibility of merge conflicts
