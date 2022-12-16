From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cudaPackages: add cudaFlags
Date: Fri, 16 Dec 2022 07:47:54 +0000
Message-ID: <205351.rc1050456116@nixpkgs.nixlore.dev>
In-Reply-To: <205351.rc1044821911@nixpkgs.nixlore.dev>
References: <205351@nixpkgs.nixlore.dev> <205351.rc1044821911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205351#discussion_r1050456116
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

https://github.com/NixOS/nixpkgs/pull/205351#discussion_r1050455594
