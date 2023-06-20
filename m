From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-local-registry: init at 0.2.3
Date: Tue, 20 Jun 2023 17:43:10 +0000
Message-ID: <238677.rc1235607718@nixpkgs.nixlore.dev>
In-Reply-To: <238677.rc1235578431@nixpkgs.nixlore.dev>
References: <238677@nixpkgs.nixlore.dev> <238677.rc1235578431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238677#discussion_r1235607718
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

Ah, I see. It is a pretty common case then. Let's skip the comment, though I'll think about whether there's some way to detect this automatically. Thank you for explaining.
