From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coder: fix web frontend building
Date: Tue, 25 Oct 2022 11:38:45 +0000
Message-ID: <197613.rc1004376663@nixpkgs.nixlore.dev>
In-Reply-To: <197613.rc1003811787@nixpkgs.nixlore.dev>
References: <197613@nixpkgs.nixlore.dev> <197613.rc1003811787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197613#discussion_r1004376663
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3570,6 +3570,8 @@ with pkgs;
>      electron = electron_11;
>    };
>  
> +  coder = callPackage ../applications/misc/coder {};

I will remove the overrides :)
