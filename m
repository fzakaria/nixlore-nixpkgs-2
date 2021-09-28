From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkadot: 0.9.9-1 -> 0.9.10
Date: Tue, 28 Sep 2021 02:33:10 +0000
Message-ID: <139660.rc717176549@nixpkgs.nixlore.dev>
In-Reply-To: <139660.patch.828e25d9e5cf@nixpkgs.nixlore.dev>
References: <139660@nixpkgs.nixlore.dev> <139660.patch.828e25d9e5cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139660#discussion_r717176549
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/polkadot/default.nix b/pkgs/applications/blockchains/polkadot/default.nix
> @@ -7,16 +7,16 @@
> [...]
>      repo = "polkadot";
>      rev = "v${version}";
> -    sha256 = "sha256-EmnrwBMHb9jpEZAG393yyMaFRRQJ6YYDRvsp+ATT7MY=";
> +    sha256 = "sha256-1iBA7R63g0UOuCmnFONc9j/7jfcHA54jJ327AL/aPIE=";
>    };
>  
> -  cargoHash = "sha256-WzsaUrqe7F4x+ShqG14kq78MTSWIxIMRa3pdr3RXrwk=";
> +  cargoHash = "sha256:1ysbyv323qmpswbnd2lvisrwnk30l4zvcidh866nrk6b6jqjag42";

Same with the prefix as above. I might consider to use the base64 encoded version of the hash here too, i.e. `gjwlsTTLzGyNQbBFtj+hYEzLs46bimYX17fiIcb2S/s=`.
