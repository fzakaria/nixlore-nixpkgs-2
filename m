From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zerobin: update to v1.0.5
Date: Thu, 08 Oct 2020 14:59:57 +0000
Message-ID: <98734.rc501791527@nixpkgs.nixlore.dev>
In-Reply-To: <98734.rc497317600@nixpkgs.nixlore.dev>
References: <98734@nixpkgs.nixlore.dev> <98734.rc497317600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98734#discussion_r501791527
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1482,20 +1482,21 @@ If you need to change a package's attribute(s) from `configuration.nix` you coul
> [...]
>      };
>    };
>  ```
>  
> -`pythonPackages.zerobin` is now globally overridden. All packages and also the
> -`zerobin` NixOS service use the new definition. Note that `python-super` refers
> +`pythonPackages.twisted` is now globally overridden. All packages and also the
> +`graphite` NixOS service use the new definition. Note that `python-super` refers

Thanks, I've merged your second suggestion.
