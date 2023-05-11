From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyCA: 2.1 -> 4.5
Date: Thu, 11 May 2023 16:19:10 +0000
Message-ID: <230821.rc1191420486@nixpkgs.nixlore.dev>
In-Reply-To: <230821.rc1191268391@nixpkgs.nixlore.dev>
References: <230821@nixpkgs.nixlore.dev> <230821.rc1191268391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230821#discussion_r1191420486
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5640,7 +5640,7 @@ with pkgs;
>  
>    waitron = callPackage ../tools/networking/waitron { };
>  
> -  pyCA = python3Packages.callPackage ../applications/video/pyca { };
> +  pyCA = python3Packages.callPackage ../applications/video/pyca { inherit jq; };

Use the regular callPackage, not the one in python3Packages.
