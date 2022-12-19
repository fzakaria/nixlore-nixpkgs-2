From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] extism-cli: init at 0.1.0
Date: Mon, 19 Dec 2022 01:07:19 +0000
Message-ID: <206786.rc1051705446@nixpkgs.nixlore.dev>
In-Reply-To: <206786.patch.f240364f7318@nixpkgs.nixlore.dev>
References: <206786@nixpkgs.nixlore.dev> <206786.patch.f240364f7318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206786#discussion_r1051705446
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/extism-cli/default.nix b/pkgs/development/tools/extism-cli/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  buildPhase = false;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p "$out/bin"
> +    cp ./extism_cli/__init__.py "$out/bin/extism"
> +    chmod +x "$out/bin/extism"

Please use install
