From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flavours: init at 0.3.5
Date: Fri, 05 Feb 2021 12:31:20 +0000
Message-ID: <112017.rc570935486@nixpkgs.nixlore.dev>
In-Reply-To: <112017.patch.e7d1e15f45ec@nixpkgs.nixlore.dev>
References: <112017@nixpkgs.nixlore.dev> <112017.patch.e7d1e15f45ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112017#discussion_r570935486
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29884,4 +29884,6 @@ in
>    lc3tools = callPackage ../development/tools/lc3tools {};
>  
>    zktree = callPackage ../applications/misc/zktree {};
> +
> +  flavours = callPackage ../applications/misc/flavours { };

Please sort this into a fitting category and sort there alphabetically.
