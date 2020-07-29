From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cfssl: 1.3.2 -> 1.4.1
Date: Wed, 29 Jul 2020 11:48:29 +0000
Message-ID: <94123.rc462238547@nixpkgs.nixlore.dev>
In-Reply-To: <94123.rc462064461@nixpkgs.nixlore.dev>
References: <94123@nixpkgs.nixlore.dev> <94123.rc462064461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94123#discussion_r462238547
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cfssl/default.nix b/pkgs/tools/security/cfssl/default.nix
> @@ -1,29 +1,55 @@
> [...]
> +      owner = "GeertJohan";
> +      repo = "go.rice";
> +      rev = "v1.0.0";
> +      sha256 = "0m1pkqnx9glf3mlx5jdaby9yxccbl02jpjgpi4m7x1hb4s2gn6vx";
> +    };
> +    vendorSha256 = "0cb5phyl2zm1xnkhvisv0lzgknsi93yzmpayg30w7jc6z4icwnw7";
> +    subPackages = [ "rice" ];
> +  };

I assume, this is considered ok then within this PR's scope. That policy doubt was was keeping ke back.
