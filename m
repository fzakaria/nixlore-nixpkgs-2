From: "ento" <ento@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zerobin: update to v1.0.5
Date: Wed, 30 Sep 2020 08:03:14 +0000
Message-ID: <98734.rc497317600@nixpkgs.nixlore.dev>
In-Reply-To: <98734.patch.a9ce4c4a0ea0@nixpkgs.nixlore.dev>
References: <98734@nixpkgs.nixlore.dev> <98734.patch.a9ce4c4a0ea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98734#discussion_r497317600
X-GitHub-Login: ento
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

Feel free to take or leave this suggestion: the reader might need to connect the dots that `graphite` uses `twisted` - so maybe

```suggestion
`pythonPackages.twisted` is now globally overridden. All packages and also the
`graphite` NixOS service, which uses `twisted`, use the new definition. Note that `python-super` refers
```

or 

```suggestion
`pythonPackages.twisted` is now globally overridden. All packages and also all
NixOS services that reference `twisted` use the new definition. Note that `python-super` refers
```
