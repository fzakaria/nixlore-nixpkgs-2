From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] Remove most python2 packages
Date: Mon, 26 Jul 2021 16:11:31 +0000
Message-ID: <131585.rc676748597@nixpkgs.nixlore.dev>
In-Reply-To: <131585.patch.f81c54944d28@nixpkgs.nixlore.dev>
References: <131585@nixpkgs.nixlore.dev> <131585.patch.f81c54944d28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131585#discussion_r676748597
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
> @@ -6,666 +6,672 @@ self: super:
> [...]
> -
> -  idna = callPackage ../development/python-modules/idna/2.nix { };
> -
> -  imagecodecs-lite = disabled super.imagecodecs-lite;
> -
> -  imbalanced-learn = callPackage ../development/python-modules/imbalanced-learn/0.4.nix { };
> -
> -  importlib-metadata = callPackage ../development/python-modules/importlib-metadata/2.nix { };

breaks nixops
