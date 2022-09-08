From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighthouse: init at 3.1.2
Date: Thu, 08 Sep 2022 07:39:22 +0000
Message-ID: <189023.rc965611400@nixpkgs.nixlore.dev>
In-Reply-To: <189023.rc965331559@nixpkgs.nixlore.dev>
References: <189023@nixpkgs.nixlore.dev> <189023.rc965331559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189023#discussion_r965611400
X-GitHub-Login: azahi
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

Yep, looks like it [is](https://github.com/NixOS/nixpkgs/blob/2da64a81275b68fdad38af669afeda43d401e94b/pkgs/build-support/rust/build-rust-package/default.nix#L157).
