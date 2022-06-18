From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Sat, 18 Jun 2022 20:49:02 +0000
Message-ID: <158486.rc901014603@nixpkgs.nixlore.dev>
In-Reply-To: <158486.patch.d35f5c2695ee@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.patch.d35f5c2695ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r901014603
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/packages.nix b/pkgs/applications/virtualization/singularity/packages.nix
> @@ -0,0 +1,63 @@
> [...]
> +      rev = "v${version}";
> +      sha256 = "qjM+2JN0KJ8WrzNCCqeK6dyOoOnVMDin/BLzgjyWy50=";
> +    };
> +
> +    vendorSha256 = "LkmfDytRr/IeRsI6B9ypSCGAvAqBjK9VFDmICYJ6eco=";
> +
> +    extraDescription = "(Sylabs's fork)";
> +    extraMeta.homepage = "http://www.sylabs.io";

```suggestion
    extraMeta.homepage = "https://sylabs.io/";
```
