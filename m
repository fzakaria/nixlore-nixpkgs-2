From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/orphans: add utility functions to find orphan packages
Date: Wed, 10 Nov 2021 20:28:28 +0000
Message-ID: <145296.rc746961346@nixpkgs.nixlore.dev>
In-Reply-To: <145296.patch.4cf12f72b6e9@nixpkgs.nixlore.dev>
References: <145296@nixpkgs.nixlore.dev> <145296.patch.4cf12f72b6e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145296#discussion_r746961346
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/orphans.nix b/lib/orphans.nix
> @@ -0,0 +1,103 @@
> [...]
> +  listMaintainers = p:
> +  if isDerivation p then
> +    (attrByPath [ "meta" "maintainers" ] [ ] p)
> +  else
> +    throw "listMaintainers must receive a package"
> +  ;
> +
> +  /* Returns the amount of maintainers that a package have

```suggestion
  /* Returns the amount of maintainers that a package have.
```
