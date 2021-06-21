From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wikidpad: init wikidpad-master-2019-07-31
Date: Mon, 21 Jun 2021 23:17:44 +0000
Message-ID: <127724.rc655763408@nixpkgs.nixlore.dev>
In-Reply-To: <127724.rc655747430@nixpkgs.nixlore.dev>
References: <127724@nixpkgs.nixlore.dev> <127724.rc655747430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127724#discussion_r655763408
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31489,6 +31489,8 @@ in
>  
>    websocketd = callPackage ../applications/networking/websocketd { };
>  
> +  wikidpad-master-2019-07-31 = callPackage ../applications/misc/wikidpad { python3 = python37; };

Why? That's unnecessarily verbose.
