From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextflow: 22.04.5 -> 22.10.4
Date: Sat, 14 Jan 2023 02:05:29 +0000
Message-ID: <195835.rc1070195738@nixpkgs.nixlore.dev>
In-Reply-To: <195835.patch.3536ac3b5539@nixpkgs.nixlore.dev>
References: <195835@nixpkgs.nixlore.dev> <195835.patch.3536ac3b5539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195835#discussion_r1070195738
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/nextflow/default.nix b/pkgs/development/interpreters/nextflow/default.nix
> @@ -2,55 +2,56 @@
> [...]
> +        Nextflow is a bioinformatics workflow manager that enables the development of portable and reproducible workflows.
> +        It supports deploying workflows on a variety of execution platforms including local, HPC schedulers, AWS Batch, Google Cloud Life Sciences, and Kubernetes.
> +        Additionally, it provides support for manage your workflow dependencies through built-in support for Conda, Docker, Singularity, and Modules.
> +      '';
> +      homepage = "https://www.nextflow.io/";
> +      changelog = "https://github.com/nextflow-io/nextflow/releases";
> +      license = licenses.asl20;
> +      maintainers = [ maintainers.Etjean maintainers.IllustratedMan-code maintainers.Emiller88 maintainers.stianlagstad ];

maintainers = with maintainers; [ Etjean IllustratedMan-code Emiller88 stianlagstad ];
