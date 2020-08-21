From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkrom: init at 1.0.1
Date: Fri, 21 Aug 2020 02:32:25 +0000
Message-ID: <95842.rc474374176@nixpkgs.nixlore.dev>
In-Reply-To: <95842.rc474191854@nixpkgs.nixlore.dev>
References: <95842@nixpkgs.nixlore.dev> <95842.rc474191854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95842#discussion_r474374176
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/mkrom/default.nix b/pkgs/development/tools/misc/mkrom/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  buildInputs = [ asciidoc libxslt.bin ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mv bin/mkrom $out/bin
> +  '';
> +
> +  hardeningDisable = [ "format" ];

Yes, and it failed on darwin.
