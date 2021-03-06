From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zerobin: update to v1.0.5
Date: Sat, 06 Mar 2021 09:15:52 +0000
Message-ID: <98734.rc588857742@nixpkgs.nixlore.dev>
In-Reply-To: <98734.patch.a9ce4c4a0ea0@nixpkgs.nixlore.dev>
References: <98734@nixpkgs.nixlore.dev> <98734.patch.a9ce4c4a0ea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98734#discussion_r588857742
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1486,29 +1486,32 @@ If you need to change a package's attribute(s) from `configuration.nix` you coul
> [...]
>  ```
>  
> -`pythonPackages.zerobin` is now globally overridden. All packages and also the
> -`zerobin` NixOS service use the new definition. Note that `python-super` refers
> -to the old package set and `python-self` to the new, overridden version.
> +`pythonPackages.twisted` is now globally overridden.
> +All packages and also all NixOS services that reference `twisted`
> +now use the new definition.

Just a suggestion you don't have to take it :)

```suggestion
(such as `services.buildbot-worker`) now use the new definition.
```
