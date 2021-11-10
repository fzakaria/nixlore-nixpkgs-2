From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dhallPackages.dhallDirectoryToNix: add function to turn a directory of Dhall files into Nix
Date: Wed, 10 Nov 2021 16:12:43 +0000
Message-ID: <144076.rc746747761@nixpkgs.nixlore.dev>
In-Reply-To: <144076.patch.599e3c2e8370@nixpkgs.nixlore.dev>
References: <144076@nixpkgs.nixlore.dev> <144076.patch.599e3c2e8370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144076#discussion_r746747761
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dhall/package-to-nix.nix b/pkgs/build-support/dhall/package-to-nix.nix
> @@ -0,0 +1,37 @@
> [...]
> +        # set the cache as writable.
> +        cp -r "${dhallPackage}/.cache" ./
> +        export XDG_CACHE_HOME=$PWD/.cache
> +        chmod -R +w ./.cache
> +
> +        dhall-to-nix <<< "${dhallPackage}/binary.dhall" > $out
> +
> +      '';

```suggestion
      '';
```
