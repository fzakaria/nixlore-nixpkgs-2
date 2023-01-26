From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Thu, 26 Jan 2023 15:33:10 +0000
Message-ID: <158486.rc1088005544@nixpkgs.nixlore.dev>
In-Reply-To: <158486.patch.d35f5c2695ee@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.patch.d35f5c2695ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r1088005544
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/packages.nix b/pkgs/applications/virtualization/singularity/packages.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +      src = fetchFromGitHub {
> +        owner = "sylabs";
> +        repo = "singularity";
> +        rev = "v${version}";
> +        hash = "sha256-bUnQXQVwaVA3Lkw3X9TBWqNBgiPxAVCHnkq0vc+CIsM=";
> +        # We don't need the conmon source submodule
> +        fetchSubmodules = false;

```suggestion
```
that is the default
