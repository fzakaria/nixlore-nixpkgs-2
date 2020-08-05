From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aflplusplus: 2.65c -> 2.66c
Date: Wed, 05 Aug 2020 07:36:41 +0000
Message-ID: <94680.rc465532292@nixpkgs.nixlore.dev>
In-Reply-To: <94680.rc465340629@nixpkgs.nixlore.dev>
References: <94680@nixpkgs.nixlore.dev> <94680.rc465340629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94680#discussion_r465532292
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -617,6 +617,7 @@ in
>      clang = clang_9;
>      llvm = llvm_9;
>      python = python37;
> +    pythonPackages = python37Packages;

That's nice, I wasn't aware of that :)
