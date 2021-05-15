From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zprint: init at 1.1.2
Date: Sat, 15 May 2021 20:57:39 +0000
Message-ID: <123150.rc633005286@nixpkgs.nixlore.dev>
In-Reply-To: <123150.patch.eacbb570cd0e@nixpkgs.nixlore.dev>
References: <123150@nixpkgs.nixlore.dev> <123150.patch.eacbb570cd0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123150#discussion_r633005286
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/zprint/default.nix b/pkgs/development/tools/zprint/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    --report-unsupported-elements-at-runtime \
> +    --initialize-at-build-time \
> +    --no-fallback
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp ${pname} $out/bin/${pname}

can be replaced with the `install` command
