From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] vtk_8: remove
Date: Mon, 18 Sep 2023 17:41:31 +0000
Message-ID: <255928.rc1329080800@nixpkgs.nixlore.dev>
In-Reply-To: <255928.rc1329037764@nixpkgs.nixlore.dev>
References: <255928@nixpkgs.nixlore.dev> <255928.rc1329037764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255928#discussion_r1329080800
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24461,9 +24457,6 @@ with pkgs;
>      python = python3;
>    };
>  
> -  opencascade = callPackage ../development/libraries/opencascade {

Fixed evaluation.
