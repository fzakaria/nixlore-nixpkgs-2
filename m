From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Thu, 19 Oct 2023 23:16:43 +0000
Message-ID: <256230.rc1366227367@nixpkgs.nixlore.dev>
In-Reply-To: <256230.rc1366187764@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev> <256230.rc1366187764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#discussion_r1366227367
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -4,6 +4,10 @@
>    MPISupport ? false, mpi,
>    buildDocs ? false,
>  
> +  # tests.gpu:
> +  callPackage,
> +  torch,

Sure, because it's not used by torch itself, only by the passthru
