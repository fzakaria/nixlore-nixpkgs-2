From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: init at 1.8.0
Date: Tue, 22 Dec 2020 20:26:03 +0000
Message-ID: <99330.rc547491612@nixpkgs.nixlore.dev>
In-Reply-To: <99330.rc543759406@nixpkgs.nixlore.dev>
References: <99330@nixpkgs.nixlore.dev> <99330.rc543759406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99330#discussion_r547491612
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jdt-language-server/default.nix b/pkgs/development/tools/jdt-language-server/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +      --add-flags "-noverify" \
> +      --add-flags "-jar $launcher" \
> +      --add-flags "-configuration $runtime_dir/config_linux" \
> +      --add-flags "-data $runtime_dir/data" \
> +      --add-flags "--add-modules=ALL-SYSTEM" \
> +      --add-flags "--add-opens java.base/java.utilj=ALL-UNNAMED" \
> +      --add-flags "--add-opens java.base/java.lang=ALL-UNNAMED" \
> +      --prefix PATH : "$wrappedPath"

Good point, that should be removed.
