From: "groodt" <groodt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel: 3.3.1 -> 3.7.2
Date: Mon, 01 Feb 2021 07:02:34 +0000
Message-ID: <105439.rc567599937@nixpkgs.nixlore.dev>
In-Reply-To: <105439.patch.00fdb28e49aa@nixpkgs.nixlore.dev>
References: <105439@nixpkgs.nixlore.dev> <105439.patch.00fdb28e49aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105439#discussion_r567599937
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dm-sonnet/default.nix b/pkgs/development/python-modules/dm-sonnet/default.nix
> @@ -19,6 +20,8 @@ let
>  
>    # first build all binaries and generate setup.py using bazel
>    bazel-build = buildBazelPackage {
> +    bazel = bazel_0_26;

Why are you making these changes? They appear unrelated / unnecessary to the upgrade of Bazel?
