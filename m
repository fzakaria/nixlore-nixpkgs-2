From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] spyder: 5.4.2 -> 5.4.5
Date: Mon, 07 Aug 2023 18:40:53 +0000
Message-ID: <247752.rc1286266414@nixpkgs.nixlore.dev>
In-Reply-To: <247752.patch.aebf0589bdee@nixpkgs.nixlore.dev>
References: <247752@nixpkgs.nixlore.dev> <247752.patch.aebf0589bdee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247752#discussion_r1286266414
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spyder/default.nix b/pkgs/development/python-modules/spyder/default.nix
> @@ -41,24 +37,21 @@
> [...]
>    src = fetchPypi {
>      inherit pname version;
> -    hash = "sha256-L8zgT7M7N+P5/9FQgf6ab7afUQXC1afzwUjAp6yKxC8=";
> +    hash = "sha256-+AUpKPjRU1it5HvYutCY/N5fH3okdQjJaYMMLPawwKI=";
>    };
>  
> -  patches = [
> -    ./dont-clear-pythonpath.patch

Did you forget to remove this patch from git?
