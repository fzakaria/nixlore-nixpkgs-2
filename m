From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goredo: 1.21.0 -> 1.30.0
Date: Sat, 29 Apr 2023 20:29:26 +0000
Message-ID: <220687.rc1181124648@nixpkgs.nixlore.dev>
In-Reply-To: <220687.rc1179479160@nixpkgs.nixlore.dev>
References: <220687@nixpkgs.nixlore.dev> <220687.rc1179479160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220687#discussion_r1181124648
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sharness/default.nix b/pkgs/development/libraries/sharness/default.nix
> @@ -41,11 +41,13 @@ stdenv.mkDerivation rec {
>  
>    doCheck = true;
>  
> +  passthru.SHARNESS_TEST_SRCDIR = finalAttrs.finalPackage + "/share/sharness";

Right, I think we also can't use placeholder 🤔
