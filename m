From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {nixos/,}clickshare-csc1: remove (qt4)
Date: Thu, 16 Jun 2022 19:40:47 +0000
Message-ID: <177913.rc899463246@nixpkgs.nixlore.dev>
In-Reply-To: <177913.patch.bd86db18330c@nixpkgs.nixlore.dev>
References: <177913@nixpkgs.nixlore.dev> <177913.patch.bd86db18330c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177913#discussion_r899463246
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25683,8 +25683,6 @@ with pkgs;
>      inherit (xorg) libSM;
>    };
>  
> -  clickshare-csc1 = callPackage ../applications/video/clickshare-csc1 { };

You probably want to add a `clickshare-csc1 = throw "...";` line to `pkgs/top-level/aliases.nix` as well.
