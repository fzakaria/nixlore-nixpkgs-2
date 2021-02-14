From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codespell: enable tests
Date: Sun, 14 Feb 2021 05:32:54 +0000
Message-ID: <112949.rc575756616@nixpkgs.nixlore.dev>
In-Reply-To: <112949.rc575651125@nixpkgs.nixlore.dev>
References: <112949@nixpkgs.nixlore.dev> <112949.rc575651125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112949#discussion_r575756616
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/codespell/default.nix b/pkgs/development/python-modules/codespell/default.nix
> @@ -1,31 +1,31 @@
> [...]
>  
> -  meta = {
> +  meta = with lib; {
>      description = "Fix common misspellings in source code";
>      homepage = "https://github.com/codespell-project/codespell";
> -    license = with lib.licenses; [ gpl2 cc-by-sa-30 ];
> -    maintainers = with lib.maintainers; [ johnazoidberg ];
> -    platforms = lib.platforms.all;

It is set by buildPythonApplication to the correct value.
