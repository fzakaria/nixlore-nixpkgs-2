From: "thmzlt" <thmzlt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kconf: init at 1.10.1
Date: Mon, 22 Mar 2021 20:47:16 +0000
Message-ID: <117265.rc599063174@nixpkgs.nixlore.dev>
In-Reply-To: <117265.rc599033887@nixpkgs.nixlore.dev>
References: <117265@nixpkgs.nixlore.dev> <117265.rc599033887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117265#discussion_r599063174
X-GitHub-Login: thmzlt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30461,4 +30461,6 @@ in
>    lc3tools = callPackage ../development/tools/lc3tools {};
>  
>    zktree = callPackage ../applications/misc/zktree {};
> +
> +  kconf = callPackage ../applications/networking/cluster/kconf { };

I tried to find a pattern, but there are networking/cluster packages spread across the entire file. Can you point to where this entry should go?
