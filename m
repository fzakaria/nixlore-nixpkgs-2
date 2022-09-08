From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: init at 1.1.189
Date: Thu, 08 Sep 2022 15:12:43 +0000
Message-ID: <186697.rc966096085@nixpkgs.nixlore.dev>
In-Reply-To: <186697.rc945726547@nixpkgs.nixlore.dev>
References: <186697@nixpkgs.nixlore.dev> <186697.rc945726547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186697#discussion_r966096085
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quarto/default.nix b/pkgs/development/libraries/quarto/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +      runHook preInstall
> +
> +      mkdir -p $out/bin
> +      mkdir -p $out/share
> +
> +      rm bin/tools/deno
> +      rm bin/tools/pandoc
> +      rm bin/tools/esbuild

``$out/bin`` must not contain subdirectories.
