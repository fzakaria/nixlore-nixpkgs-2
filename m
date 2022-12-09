From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cudaPackages: add cudaFlags
Date: Fri, 09 Dec 2022 20:30:58 +0000
Message-ID: <205351.rc1044821911@nixpkgs.nixlore.dev>
In-Reply-To: <205351.patch.0967da575d55@nixpkgs.nixlore.dev>
References: <205351@nixpkgs.nixlore.dev> <205351.patch.0967da575d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205351#discussion_r1044821911
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -3,7 +3,6 @@
>    mklDnnSupport ? true, useSystemNccl ? true,
>    MPISupport ? false, mpi,
>    buildDocs ? false,
> -  cudaArchList ? null,

Same as comment above re removing per-package customization
