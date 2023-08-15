From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apparency: init at 1.5.1
Date: Tue, 15 Aug 2023 17:13:55 +0000
Message-ID: <249290.rc1294892792@nixpkgs.nixlore.dev>
In-Reply-To: <249290.patch.afd4607cf467@nixpkgs.nixlore.dev>
References: <249290@nixpkgs.nixlore.dev> <249290.patch.afd4607cf467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249290#discussion_r1294892792
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apparency/default.nix b/pkgs/os-specific/darwin/apparency/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +    mkdir -p "$out/Applications/Apparency.app"
> +    cp -R . "$out/Applications/Apparency.app"
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {

Please keep the `meta` attributes sorted alphabetically and add a `meta.mainProgram` attribute.
