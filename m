From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Fri, 06 Oct 2023 12:39:28 +0000
Message-ID: <257780.rc1348667923@nixpkgs.nixlore.dev>
In-Reply-To: <257780.rc1348666508@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev> <257780.rc1348666508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#discussion_r1348667923
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/wrapper.nix b/pkgs/applications/misc/blender/wrapper.nix
> @@ -2,7 +2,7 @@
>  , lib
>  , blender
>  , makeWrapper
> -, python3Packages
> +, pythonPackages

`pythonPackages ? blender.pythonPackages`

Just check if it gets the default values right.
