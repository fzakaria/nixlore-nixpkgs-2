From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urbit: remove old urbit; init at 1.20
Date: Mon, 20 Feb 2023 21:51:14 +0000
Message-ID: <216731.rc1112345084@nixpkgs.nixlore.dev>
In-Reply-To: <216731.rc1112182590@nixpkgs.nixlore.dev>
References: <216731@nixpkgs.nixlore.dev> <216731.rc1112182590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216731#discussion_r1112345084
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2551,6 +2551,8 @@ with pkgs;
>  
>    iqueue = callPackage ../development/libraries/iqueue { };
>  
> +  vere = callPackage ../misc/vere { };

Okay, I think that makes sense. Let's also remove the urbit expression that is dead code now.
