From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxc: increase test timeout
Date: Thu, 17 Aug 2023 10:50:44 +0000
Message-ID: <249709.rc1297050434@nixpkgs.nixlore.dev>
In-Reply-To: <249709.patch.650d6258c833@nixpkgs.nixlore.dev>
References: <249709@nixpkgs.nixlore.dev> <249709.patch.650d6258c833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249709#discussion_r1297050434
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxc/default.nix b/pkgs/development/libraries/libxc/default.nix
> @@ -11,6 +11,11 @@ stdenv.mkDerivation rec {
>      hash = "sha256-JYhuyW95I7Q0edLIe7H//+ej5vh6MdAGxXjmNxDMuhQ=";
>    };
>  
> +  postPatch = ''

Could you please put in a comment, stating that is already in the upstream and can be removed with the next update?
