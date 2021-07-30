From: "i077" <i077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/modules: Nicer nice level handling
Date: Fri, 30 Jul 2021 18:39:36 +0000
Message-ID: <122847.rc680148946@nixpkgs.nixlore.dev>
In-Reply-To: <122847.patch.d69c89ed4ebc@nixpkgs.nixlore.dev>
References: <122847@nixpkgs.nixlore.dev> <122847.patch.d69c89ed4ebc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122847#discussion_r680148946
X-GitHub-Login: i077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -451,6 +451,8 @@ rec {
>        nestedTypes.elemType = elemType;
>      };
>  
> +    niceness = types.ints.between (-20) 19;

Sorry for the nit, but I think this'd be better placed near the `int` type (right below where `ports` is defined).
