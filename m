From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] runLaTeX: fixed empty table of contents + refactor
Date: Wed, 18 Nov 2020 22:25:35 +0000
Message-ID: <104185.rc526464253@nixpkgs.nixlore.dev>
In-Reply-To: <104185.patch.cdf63f308d36@nixpkgs.nixlore.dev>
References: <104185@nixpkgs.nixlore.dev> <104185.patch.cdf63f308d36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104185#discussion_r526464253
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/nix/run-latex.sh b/pkgs/tools/typesetting/tex/nix/run-latex.sh
> @@ -61,10 +66,7 @@ if test -n "$copySources"; then
> [...]
>  
>  
> -echo "PASS 1..."
>  runLaTeX
> -echo
> -
>  
>  for auxFile in $(find . -name "*.aux"); do

Would it be possible to detect section references in the aux file?
