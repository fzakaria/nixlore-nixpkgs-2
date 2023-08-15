From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apparency: init at 1.5.1
Date: Tue, 15 Aug 2023 11:43:52 +0000
Message-ID: <249290.rc1294484446@nixpkgs.nixlore.dev>
In-Reply-To: <249290.rc1294469081@nixpkgs.nixlore.dev>
References: <249290@nixpkgs.nixlore.dev> <249290.rc1294469081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249290#discussion_r1294484446
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apparency/default.nix b/pkgs/os-specific/darwin/apparency/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  nativeBuildInputs = [ undmg ];
> +
> +  sourceRoot = "Apparency.app";
> +
> +  installPhase = ''
> +    mkdir -p "$out/Applications/Apparency.app"
> +    cp -R . "$out/Applications/Apparency.app"
> +  '';

Updated 👍
