From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-local-registry: init at 0.2.3
Date: Tue, 20 Jun 2023 17:21:26 +0000
Message-ID: <238677.rc1235578431@nixpkgs.nixlore.dev>
In-Reply-To: <238677.patch.651cd4e4c7a6@nixpkgs.nixlore.dev>
References: <238677@nixpkgs.nixlore.dev> <238677.patch.651cd4e4c7a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238677#discussion_r1235578431
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-local-registry/default.nix b/pkgs/development/tools/rust/cargo-local-registry/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    curl
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    curl
> +    openssl
> +    zlib

Could we add a short comment that explains what the presence of `zlib` enables? I couldn't tell from skimming the code, and (on my M1 Mac) the binary builds without it.
