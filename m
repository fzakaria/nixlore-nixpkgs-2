From: "macalinao" <macalinao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aptos: init at unstable-2022-08-26
Date: Mon, 05 Sep 2022 17:11:25 +0000
Message-ID: <188850.rc963060774@nixpkgs.nixlore.dev>
In-Reply-To: <188850.rc962305969@nixpkgs.nixlore.dev>
References: <188850@nixpkgs.nixlore.dev> <188850.rc962305969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188850#discussion_r963060774
X-GitHub-Login: macalinao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/aptos/default.nix b/pkgs/applications/blockchains/aptos/default.nix
> @@ -0,0 +1,158 @@
> [...]
> +        openssl # libssl
> +      ] ++ (
> +        lib.optional stdenv.isDarwin [
> +          libiconv
> +          DiskArbitration
> +          Foundation
> +        ]
> +      );

Updated
