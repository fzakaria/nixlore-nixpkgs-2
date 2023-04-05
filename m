From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hase: init at unstable-2020-10-06
Date: Wed, 05 Apr 2023 03:23:32 +0000
Message-ID: <220664.rc1157981312@nixpkgs.nixlore.dev>
In-Reply-To: <220664.rc1157943399@nixpkgs.nixlore.dev>
References: <220664@nixpkgs.nixlore.dev> <220664.rc1157943399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220664#discussion_r1157981312
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23552,6 +23552,8 @@ with pkgs;
>  
>    spaceship-prompt = callPackage ../shells/zsh/spaceship-prompt {};
>  
> +  sparrow3d = callPackage ../development/libraries/sparrow3d {};

okay, i've split the commit
