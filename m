From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s: test all versions
Date: Fri, 10 Feb 2023 07:39:26 +0000
Message-ID: <215482.rc1102384253@nixpkgs.nixlore.dev>
In-Reply-To: <215482.rc1101703703@nixpkgs.nixlore.dev>
References: <215482@nixpkgs.nixlore.dev> <215482.rc1101703703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215482#discussion_r1102384253
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/k3s/default.nix b/nixos/tests/k3s/default.nix
> @@ -1,9 +1,18 @@
> [...]
> -}
> +let
> +  allK3s = with pkgs; [
> +    k3s_1_23
> +    k3s_1_24
> +    k3s_1_25
> +    k3s_1_26
> +  ];

This changed the structure from a attrlist of tests to an attrlist of attrlists of tests. I guess it doesn't matter.
