From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wordlists: init at unstable-2020-11-23
Date: Sat, 16 Jan 2021 17:31:20 +0000
Message-ID: <104712.rc558974814@nixpkgs.nixlore.dev>
In-Reply-To: <104712.rc558971615@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev> <104712.rc558971615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712#discussion_r558974814
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28936,5 +28936,7 @@ in
>  
>    lc3tools = callPackage ../development/tools/lc3tools {};
>  
> +  security-wordlists = callPackage ../tools/security/wordlists/default.nix {};

also, I'm not a big fan of new attrs at the end of `all-packages.nix`, usually leads to a lot of merge conflicts.
