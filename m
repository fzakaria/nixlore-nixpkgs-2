From: "shnarazk" <shnarazk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbqn: add replxx option
Date: Thu, 08 Dec 2022 15:01:38 +0000
Message-ID: <203989.rc1043453697@nixpkgs.nixlore.dev>
In-Reply-To: <203989.rc1041408427@nixpkgs.nixlore.dev>
References: <203989@nixpkgs.nixlore.dev> <203989.rc1041408427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203989#discussion_r1043453697
X-GitHub-Login: shnarazk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bqn/cbqn/default.nix b/pkgs/development/interpreters/bqn/cbqn/default.nix
> @@ -4,18 +4,27 @@
> [...]
>  , mbqn-source ? null
> +, enableReplxx ? false
>  , libffi
>  , pkg-config
>  }:
>  
>  let
> +  # TODO: these submodules should be spareted libraries.

done
