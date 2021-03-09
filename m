From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize: 3.10.0 -> 4.0.5
Date: Tue, 09 Mar 2021 09:06:49 +0000
Message-ID: <115490.rc590101865@nixpkgs.nixlore.dev>
In-Reply-To: <115490.rc590096514@nixpkgs.nixlore.dev>
References: <115490@nixpkgs.nixlore.dev> <115490.rc590096514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115490#discussion_r590101865
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kustomize/default.nix b/pkgs/development/tools/kustomize/default.nix
> @@ -17,13 +17,17 @@ buildGoModule rec {
> [...]
>      repo = pname;
>      rev = "kustomize/v${version}";
> -    sha256 = "1qr0mi83df8d9qd2svyr1h26pg97qi67nnygrkydnp8an28k48hi";
> +    sha256 = "sha256-rv65sDr6V6hEYgIRxS1OSu9txmW75F7/YGAy/zRXGyY=";
>    };
>  
> +  # TODO: Remove once https://github.com/kubernetes-sigs/kustomize/pull/3708
> +  # got merged.

Fixed as suggested :+1:
