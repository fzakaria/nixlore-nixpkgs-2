From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Use mpi attribute consistently to provide a default MPI implementation
Date: Mon, 11 Jan 2021 09:34:44 +0000
Message-ID: <108983.rc554917876@nixpkgs.nixlore.dev>
In-Reply-To: <108983.rc554654487@nixpkgs.nixlore.dev>
References: <108983@nixpkgs.nixlore.dev> <108983.rc554654487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108983#discussion_r554917876
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6211,6 +6210,8 @@ in
>  
>    mpack = callPackage ../tools/networking/mpack { };
>  
> +  mpi = openmpi;

I moved it next to `openmpi`.
