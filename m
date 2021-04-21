From: "sayanarijit" <sayanarijit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xplr: init at 0.5.4
Date: Wed, 21 Apr 2021 01:54:26 +0000
Message-ID: <119976.rc617147057@nixpkgs.nixlore.dev>
In-Reply-To: <119976.rc617059736@nixpkgs.nixlore.dev>
References: <119976@nixpkgs.nixlore.dev> <119976.rc617059736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119976#discussion_r617147057
X-GitHub-Login: sayanarijit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31057,4 +31057,6 @@ in
>    lc3tools = callPackage ../development/tools/lc3tools {};
>  
>    zktree = callPackage ../applications/misc/zktree {};
> +
> +  xplr = callPackage ../applications/misc/xplr {};

I think it belongs in the same category as `ranger`, `nnn`, `vifm` etc. i.e. `applications/misc`. Sorted.
