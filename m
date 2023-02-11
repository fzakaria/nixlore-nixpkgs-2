From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add fastai
Date: Sat, 11 Feb 2023 17:30:18 +0000
Message-ID: <215614.rc1103668414@nixpkgs.nixlore.dev>
In-Reply-To: <215614.patch.e9be42072d49@nixpkgs.nixlore.dev>
References: <215614@nixpkgs.nixlore.dev> <215614.patch.e9be42072d49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215614#discussion_r1103668414
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastai/default.nix b/pkgs/development/python-modules/fastai/default.nix
> @@ -0,0 +1,53 @@
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, fastprogress
> +, fastcore
> +, fastdownload
> +, torchvision-bin

Why `torchvision-bin` instead of `torchvision`?
