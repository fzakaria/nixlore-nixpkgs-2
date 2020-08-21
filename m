From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkrom: init at 1.0.1
Date: Fri, 21 Aug 2020 03:00:51 +0000
Message-ID: <95842.rc474381730@nixpkgs.nixlore.dev>
In-Reply-To: <95842.rc474191716@nixpkgs.nixlore.dev>
References: <95842@nixpkgs.nixlore.dev> <95842.rc474191716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95842#discussion_r474381730
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/mkrom/default.nix b/pkgs/development/tools/misc/mkrom/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildInputs = [ asciidoc libxslt.bin ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mv bin/mkrom $out/bin
> +  '';

I tried removing `installPhase` and the build failed.
