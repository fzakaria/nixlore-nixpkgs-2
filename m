From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aflplusplus: 2.65c -> 2.66c
Date: Tue, 04 Aug 2020 21:28:09 +0000
Message-ID: <94680.rc465340629@nixpkgs.nixlore.dev>
In-Reply-To: <94680@nixpkgs.nixlore.dev>
References: <94680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94680#discussion_r465340629
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -617,6 +617,7 @@ in
>      clang = clang_9;
>      llvm = llvm_9;
>      python = python37;
> +    pythonPackages = python37Packages;

You can actually access a `python`'s packages through `python.pkgs`, which would be more elegant in this case than adding a new arg.
