From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart-sass-embedded: init at 1.62.1
Date: Thu, 27 Apr 2023 17:22:37 +0000
Message-ID: <227286.rc1179481396@nixpkgs.nixlore.dev>
In-Reply-To: <227286.patch.b7b2b2ad28d1@nixpkgs.nixlore.dev>
References: <227286@nixpkgs.nixlore.dev> <227286.patch.b7b2b2ad28d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227286#discussion_r1179481396
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/dart-sass-embedded/default.nix b/pkgs/misc/dart-sass-embedded/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  version = "1.62.1";
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  nativeBuildInputs = lib.optional stdenvNoCC.hostPlatform.isLinux autoPatchelfHook;
> +
> +  src = let base = "https://github.com/sass/dart-sass-embedded/releases/download/${version}/sass_embedded-${version}"; in

Why not compile from source?
