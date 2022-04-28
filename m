From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.limits: enable tests
Date: Thu, 28 Apr 2022 22:42:23 +0000
Message-ID: <170334.rc861360799@nixpkgs.nixlore.dev>
In-Reply-To: <170334.rc859984890@nixpkgs.nixlore.dev>
References: <170334@nixpkgs.nixlore.dev> <170334.rc859984890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170334#discussion_r861360799
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/limits/default.nix b/pkgs/development/python-modules/limits/default.nix
> @@ -1,21 +1,69 @@
> [...]
>    };
>  
> -  propagatedBuildInputs = [ six ];
> +  propagatedBuildInputs = [
> +    setuptools
> +    redis
> +    pymemcache
> +    pymongo

Remove, thanks.
