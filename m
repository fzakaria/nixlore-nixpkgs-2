From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] preload: init at 0.6.4
Date: Wed, 08 Nov 2023 17:29:15 +0000
Message-ID: <260902.rc1386975407@nixpkgs.nixlore.dev>
In-Reply-To: <260902.patch.a08e49d5d252@nixpkgs.nixlore.dev>
References: <260902@nixpkgs.nixlore.dev> <260902.patch.a08e49d5d252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260902#discussion_r1386975407
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/preload/package.nix b/pkgs/by-name/pr/preload/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchzip {
> +    url =
> +      "mirror://sourceforge/preload/preload-${version}.tar.gz";
> +    hash = "sha256-vAIaSwvbUFyTl6DflFhuSaMuX9jPVBah+Nl6c/fUbAM=";
> +  };
> +
> +  patches = [
> +    #Prevents creation of /var directories on build

nit
```suggestion
    # Prevents creation of /var directories on build
```
