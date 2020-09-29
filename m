From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zerobin: update to v1.0.5
Date: Tue, 29 Sep 2020 10:28:32 +0000
Message-ID: <98734.rc496610200@nixpkgs.nixlore.dev>
In-Reply-To: <98734.rc495833950@nixpkgs.nixlore.dev>
References: <98734@nixpkgs.nixlore.dev> <98734.rc495833950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98734#discussion_r496610200
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1482,29 +1482,29 @@ If you need to change a package's attribute(s) from `configuration.nix` you coul
> [...]
>          });
>        };
>      };
>    };
>  ```
>  
> -`pythonPackages.zerobin` is now globally overridden. All packages and also the
> -`zerobin` NixOS service use the new definition. Note that `python-super` refers

@ento I've replaced `scipy` by `twisted` as you suggested.
