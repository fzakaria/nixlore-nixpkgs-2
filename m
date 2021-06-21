From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlint: init at 0.15.1
Date: Mon, 21 Jun 2021 06:20:13 +0000
Message-ID: <127625.rc655102556@nixpkgs.nixlore.dev>
In-Reply-To: <127625.patch.1c2b098fa4d9@nixpkgs.nixlore.dev>
References: <127625@nixpkgs.nixlore.dev> <127625.patch.1c2b098fa4d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127625#discussion_r655102556
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1535,6 +1535,8 @@ in
>  
>    gitless = callPackage ../applications/version-management/gitless { python = python3; };
>  
> +  gitlint = python3Packages.callPackage ../tools/misc/gitlint { };

This should go into `pkgs/top-level/python-packages.nix`
