From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyspread: fix build and simplify expression
Date: Fri, 02 Apr 2021 22:44:27 +0000
Message-ID: <117906.rc606470858@nixpkgs.nixlore.dev>
In-Reply-To: <117906.rc603341581@nixpkgs.nixlore.dev>
References: <117906@nixpkgs.nixlore.dev> <117906.rc603341581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117906#discussion_r606470858
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/pyspread/default.nix b/pkgs/applications/office/pyspread/default.nix
> @@ -1,44 +1,50 @@
> [...]
> +  src = python3.pkgs.fetchPypi {
>      inherit pname version;
>      sha256 = "sha256-05bC+Uvx72FAh3qxkgXm8jdb/gHRv1D/M7tjOEdE3Xg=";
>    };
>  
> -  pythonLibs = [
> +  patches = [
> +    # https://gitlab.com/pyspread/pyspread/-/merge_requests/34

I hope so.
