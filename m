From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] yggdrasil: add 0.4
Date: Wed, 07 Jul 2021 11:06:30 +0000
Message-ID: <129326.rc665269838@nixpkgs.nixlore.dev>
In-Reply-To: <129326.r700871990@nixpkgs.nixlore.dev>
References: <129326@nixpkgs.nixlore.dev> <129326.r700871990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129326#discussion_r665269838
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/yggdrasil/0.4.nix b/pkgs/tools/networking/yggdrasil/0.4.nix
> @@ -0,0 +1,41 @@
> +{ lib, buildGoModule, fetchFromGitHub, nixosTests }:

Is it possible to just parametrize this file instead of copying the entire config? Also it seems like it would just be best to replace 0.3.
