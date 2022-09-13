From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scilab-bin: add darwin support
Date: Tue, 13 Sep 2022 09:11:23 +0000
Message-ID: <189206.rc969358989@nixpkgs.nixlore.dev>
In-Reply-To: <189206.patch.34456529c9dc@nixpkgs.nixlore.dev>
References: <189206@nixpkgs.nixlore.dev> <189206.patch.34456529c9dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189206#discussion_r969358989
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/scilab-bin/default.nix b/pkgs/applications/science/math/scilab-bin/default.nix
> @@ -1,100 +1,119 @@
> [...]
> +        mkdir -p $dir
> +        mv $path $newpath
> +      done
> +
> +      # Removing emptied folders
> +      rm -rf $out/opt/scilab-${version}/share/{applications,icons}
> +
> +      # Moving other share/ folders

```suggestion
```
