From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.menhirLib: 20220210 -> 20230608
Date: Wed, 28 Jun 2023 09:00:31 +0000
Message-ID: <238050.rc1244912781@nixpkgs.nixlore.dev>
In-Reply-To: <238050.rc1244298469@nixpkgs.nixlore.dev>
References: <238050@nixpkgs.nixlore.dev> <238050.rc1244298469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238050#discussion_r1244912781
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ligo/default.nix b/pkgs/development/compilers/ligo/default.nix
> @@ -1,6 +1,7 @@
>  { stdenv
>  , lib
>  , fetchFromGitLab
> +, fetchpatch

Forgot to remove it, will fix
