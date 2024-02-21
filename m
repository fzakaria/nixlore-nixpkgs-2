From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcumgr: init at unstable-2022-10-04
Date: Wed, 21 Feb 2024 20:51:46 +0000
Message-ID: <244930.rc1498296840@nixpkgs.nixlore.dev>
In-Reply-To: <244930.patch.50cdb7d329ea@nixpkgs.nixlore.dev>
References: <244930@nixpkgs.nixlore.dev> <244930.patch.50cdb7d329ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244930#discussion_r1498296840
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1776,6 +1776,8 @@ with pkgs;
>  
>    mbidled = callPackage ../tools/networking/mbidled { };
>  
> +  mcumgr = callPackage ../tools/admin/mcumgr { };

Move to by-name hierarchy.
