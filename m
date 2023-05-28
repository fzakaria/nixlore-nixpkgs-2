From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openbugs: init at 3.2.3
Date: Sun, 28 May 2023 12:07:53 +0000
Message-ID: <233506.rc1208530652@nixpkgs.nixlore.dev>
In-Reply-To: <233506.rc1208497612@nixpkgs.nixlore.dev>
References: <233506@nixpkgs.nixlore.dev> <233506.rc1208497612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233506#discussion_r1208530652
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1600,6 +1600,8 @@ with pkgs;
>  
>    ocs-url = libsForQt5.callPackage ../tools/misc/ocs-url { };
>  
> +  openbugs = callPackage ../applications/science/machine-learning/openbugs { };

pkgsi686Linux means "build 32-bit binaries, even on 64-bit", which is exactly what we want here, right?
