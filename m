From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfstoneextract: init at 1.2
Date: Fri, 30 Jun 2023 16:56:54 +0000
Message-ID: <240583.rc1248089994@nixpkgs.nixlore.dev>
In-Reply-To: <240583.patch.74aa74f3784a@nixpkgs.nixlore.dev>
References: <240583@nixpkgs.nixlore.dev> <240583.patch.74aa74f3784a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240583#discussion_r1248089994
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/wolfstoneextract/default.nix b/pkgs/games/wolfstoneextract/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    hash = "sha256-yrYLP2ewOtiry+EgH1IEaxz2Q55mqQ6mRGSxzVUnJ8Q=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +
> +  meta = with lib; {

Would you please add `meta.platforms`?
According to the build logs, aarch64-linux may not be supported.
