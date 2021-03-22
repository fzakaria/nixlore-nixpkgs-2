From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kconf: init at 1.10.1
Date: Mon, 22 Mar 2021 19:59:22 +0000
Message-ID: <117265.rc599033887@nixpkgs.nixlore.dev>
In-Reply-To: <117265.patch.c0fd5125c19f@nixpkgs.nixlore.dev>
References: <117265@nixpkgs.nixlore.dev> <117265.patch.c0fd5125c19f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117265#discussion_r599033887
X-GitHub-Login: SuperSandro2000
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

Please sort this entry into a category and there alphabetically.
