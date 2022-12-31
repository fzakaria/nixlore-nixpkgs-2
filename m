From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oculante: init at 0.6.38
Date: Sat, 31 Dec 2022 16:25:34 +0000
Message-ID: <208393.rc1059661016@nixpkgs.nixlore.dev>
In-Reply-To: <208393.rc1059570625@nixpkgs.nixlore.dev>
References: <208393@nixpkgs.nixlore.dev> <208393.rc1059570625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208393#discussion_r1059661016
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/oculante/default.nix b/pkgs/applications/graphics/oculante/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  ];
> +
> +  checkFlagsArray = [ "--skip=tests::net" ]; # requires network access
> +
> +  buildInputs = [
> +    openssl
> +    fontconfig
> +    nasm

I tried moving it to nativeBuildInputs and it just worked, what error messages did you get?
