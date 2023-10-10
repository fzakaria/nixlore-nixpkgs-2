From: "arkivm" <arkivm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arxiv-latex-cleaner: init at v1.0.1
Date: Tue, 10 Oct 2023 20:51:45 +0000
Message-ID: <260105.rc1353369187@nixpkgs.nixlore.dev>
In-Reply-To: <260105.rc1353278134@nixpkgs.nixlore.dev>
References: <260105@nixpkgs.nixlore.dev> <260105.rc1353278134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260105#discussion_r1353369187
X-GitHub-Login: arkivm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -273,6 +273,8 @@ with pkgs;
>  
>    altserver-linux = callPackage ../tools/misc/altserver-linux { };
>  
> +  arxiv-latex-cleaner = callPackage ../tools/misc/arxiv-latex-cleaner { };

That's much cleaner. Updated. Thanks
