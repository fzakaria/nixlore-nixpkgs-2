From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luastatus: init at 0.6.0
Date: Wed, 20 Sep 2023 22:22:53 +0000
Message-ID: <256033.rc1332238574@nixpkgs.nixlore.dev>
In-Reply-To: <256033.rc1332033519@nixpkgs.nixlore.dev>
References: <256033@nixpkgs.nixlore.dev> <256033.rc1332033519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256033#discussion_r1332238574
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luastatus/package.nix b/pkgs/by-name/lu/luastatus/package.nix
> @@ -0,0 +1,77 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +# Native Build Inputs
> +, cmake
> +, pkg-config
> +, makeWrapper
> +# Dependencies

fixed in https://github.com/NixOS/nixpkgs/pull/256033/commits/a303b8979d8f94e8bbe55741dfc716312b687328
