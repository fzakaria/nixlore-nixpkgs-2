From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart-sass-embedded: init at 1.62.1
Date: Fri, 28 Apr 2023 22:54:08 +0000
Message-ID: <227286.rc1180868240@nixpkgs.nixlore.dev>
In-Reply-To: <227286.rc1179481396@nixpkgs.nixlore.dev>
References: <227286@nixpkgs.nixlore.dev> <227286.rc1179481396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227286#discussion_r1180868240
X-GitHub-Login: kira-bruneau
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

Oh oops, sorry gave the link for the non-embedded repo, but the embedded ones still look straightforward: https://github.com/sass/dart-sass-embedded#development
