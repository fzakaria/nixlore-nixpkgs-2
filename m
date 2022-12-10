From: "edmundmiller" <edmundmiller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextflow: 22.04.5 -> 22.10.4
Date: Sat, 10 Dec 2022 13:26:53 +0000
Message-ID: <195835.rc1045085501@nixpkgs.nixlore.dev>
In-Reply-To: <195835.patch.3536ac3b5539@nixpkgs.nixlore.dev>
References: <195835@nixpkgs.nixlore.dev> <195835.patch.3536ac3b5539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195835#discussion_r1045085501
X-GitHub-Login: edmundmiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/nextflow/default.nix b/pkgs/development/interpreters/nextflow/default.nix
> @@ -8,49 +8,47 @@
> [...]
> -
> -      It supports deploying workflows on a variety of execution platforms including local, HPC schedulers, AWS Batch, Google Cloud Life Sciences, and Kubernetes.
> -
> -      Additionally, it provides support for manage your workflow dependencies through built-in support for Conda, Docker, Singularity, and Modules.
> +let
> +  nextflow = stdenv.mkDerivation rec {
> +    pname = "nextflow";
> +    version = "22.10.0";

```suggestion
    version = "22.10.4";
```
Since it's been a while
