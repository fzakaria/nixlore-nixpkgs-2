From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beetsPackages.filetote: init at 1.0.1
Date: Sun, 11 May 2025 22:23:10 +0000
Message-ID: <257943.rc2083635799@nixpkgs.nixlore.dev>
In-Reply-To: <257943.rc2083290465@nixpkgs.nixlore.dev>
References: <257943@nixpkgs.nixlore.dev> <257943.rc2083290465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257943#discussion_r2083635799
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/plugins/filetote.nix b/pkgs/tools/audio/beets/plugins/filetote.nix
> @@ -0,0 +1,84 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace pyproject.toml --replace-fail "poetry-core<2.0.0" "poetry-core"
> +  '';
> +
> +  build-system = [ python3Packages.poetry-core ];
> +
> +  dependencies =
> +    [ beets ]

Thanks for looking into it and the explanation!
