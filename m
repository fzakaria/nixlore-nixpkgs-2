From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ironwail: init at 0.7.0
Date: Tue, 13 Jun 2023 10:33:19 +0000
Message-ID: <237506.rc1227906576@nixpkgs.nixlore.dev>
In-Reply-To: <237506.patch.d6843dc8c3cd@nixpkgs.nixlore.dev>
References: <237506@nixpkgs.nixlore.dev> <237506.patch.d6843dc8c3cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237506#discussion_r1227906576
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -36797,6 +36797,8 @@ with pkgs;
>  
>    ivan = callPackage ../games/ivan { };
>  
> +  ironwail = callPackage ../games/ironwail { };

While I'm perfectly aware that `all-packages.nix` is not sorted perfectly, I would kindly ask you to avoid adding entropy to this file and move this entry before `ivan` and after `iortcw_sp`.
