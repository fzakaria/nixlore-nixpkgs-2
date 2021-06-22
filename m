From: "malbarbo" <malbarbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm3: init at 0.5.0
Date: Tue, 22 Jun 2021 11:07:04 +0000
Message-ID: <127687.rc656113955@nixpkgs.nixlore.dev>
In-Reply-To: <127687.rc655610714@nixpkgs.nixlore.dev>
References: <127687@nixpkgs.nixlore.dev> <127687.rc655610714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127687#discussion_r656113955
X-GitHub-Login: malbarbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/wasm3/default.nix b/pkgs/development/interpreters/wasm3/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  # https://github.com/vshymanskyy/uvwasi is fetched by the build script.
> +  GIT_SSL_CAINFO = "${cacert}/etc/ssl/certs/ca-bundle.crt";
> +
> +  nativeBuildInputs = [ cmake git ];
> +
> +  installPhase = "mkdir -p $out/bin/; cp -a wasm3 $out/bin/";
> +

:+1:
