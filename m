From: "centromere" <centromere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lighthouse: init at 2.5.1
Date: Mon, 29 Aug 2022 17:01:33 +0000
Message-ID: <185503.rc957581745@nixpkgs.nixlore.dev>
In-Reply-To: <185503.patch.04c34e130b69@nixpkgs.nixlore.dev>
References: <185503@nixpkgs.nixlore.dev> <185503.patch.04c34e130b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185503#discussion_r957581745
X-GitHub-Login: centromere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/lighthouse/default.nix b/pkgs/applications/blockchains/lighthouse/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    "-p lighthouse"
> +  ];
> +
> +  nativeBuildInputs = [
> +    # https://lighthouse-book.sigmaprime.io/installation-source.html
> +    clang
> +    cmake
> +    llvmPackages.libclang

I am not certain `llvmPackages.libclang` is required here, since it is referenced below.
