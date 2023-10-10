From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arxiv-latex-cleaner: init at v1.0.1
Date: Tue, 10 Oct 2023 20:19:25 +0000
Message-ID: <260105.rc1353278134@nixpkgs.nixlore.dev>
In-Reply-To: <260105@nixpkgs.nixlore.dev>
References: <260105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260105#discussion_r1353278134
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -273,6 +273,8 @@ with pkgs;
>  
>    altserver-linux = callPackage ../tools/misc/altserver-linux { };
>  
> +  arxiv-latex-cleaner = callPackage ../tools/misc/arxiv-latex-cleaner { };

Please move the package file to `pkgs/by-name/ar/arxiv-latex-cleaner/package.nix` and remove it from `all-packages.nix`.
See here for more information: https://github.com/NixOS/rfcs/blob/master/rfcs/0140-simple-package-paths.md
