From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oha: init at 0.4.6
Date: Sat, 11 Sep 2021 20:33:10 +0000
Message-ID: <137183.rc706668606@nixpkgs.nixlore.dev>
In-Reply-To: <137183.rc705390159@nixpkgs.nixlore.dev>
References: <137183@nixpkgs.nixlore.dev> <137183.rc705390159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137183#discussion_r706668606
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/oha/default.nix b/pkgs/tools/networking/oha/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  cargoSha256 = "1nx2lvbjflsjma5q9ck6vq499hf75w91i4h8wlzr83wqk37i7rhc";
> +
> +  nativeBuildInputs = lib.optional stdenv.isLinux pkg-config;
> +
> +  buildInputs = lib.optional stdenv.isLinux openssl
> +    ++ lib.optional stdenv.isDarwin Security;
> +
> +  # tests don't work inside the sandbox

I'm on nixos
