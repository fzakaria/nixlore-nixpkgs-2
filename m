From: "centromere" <centromere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighthouse: init at 3.1.2
Date: Wed, 07 Sep 2022 23:40:54 +0000
Message-ID: <189023.rc965383958@nixpkgs.nixlore.dev>
In-Reply-To: <189023.rc965331559@nixpkgs.nixlore.dev>
References: <189023@nixpkgs.nixlore.dev> <189023.rc965331559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189023#discussion_r965383958
X-GitHub-Login: centromere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/lighthouse/default.nix b/pkgs/applications/blockchains/lighthouse/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +    version = "v${lighthouse.version}";
> +  };
> +
> +  meta = with lib; {
> +    description = "Ethereum consensus client in Rust";
> +    homepage = "https://lighthouse.sigmaprime.io/";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ centromere ];

Isn't `platforms.unix ++ platforms.darwin` the default?
