From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restinio: init 0.6.13
Date: Mon, 04 Oct 2021 09:18:01 +0000
Message-ID: <140439.rc721184189@nixpkgs.nixlore.dev>
In-Reply-To: <140439.patch.3a242c0594fa@nixpkgs.nixlore.dev>
References: <140439@nixpkgs.nixlore.dev> <140439.patch.3a242c0594fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140439#discussion_r721184189
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33064,4 +33064,6 @@ with pkgs;
>    zthrottle = callPackage ../tools/misc/zthrottle { };
>  
>    zktree = callPackage ../applications/misc/zktree {};
> +
> +  restinio = callPackage ../development/libraries/restinio {};

Please sort this into a fitting category and sort there alphabetically.
