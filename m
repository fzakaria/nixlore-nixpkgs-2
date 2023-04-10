From: "LostAttractor" <LostAttractor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kuro: init at 9.0.0
Date: Mon, 10 Apr 2023 06:56:27 +0000
Message-ID: <211022.rc1161486241@nixpkgs.nixlore.dev>
In-Reply-To: <211022.rc1161226105@nixpkgs.nixlore.dev>
References: <211022@nixpkgs.nixlore.dev> <211022.rc1161226105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211022#discussion_r1161486241
X-GitHub-Login: LostAttractor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kuro/default.nix b/pkgs/applications/misc/kuro/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    runHook preInstall
> +
> +    # resources
> +    mkdir -p "$out/share/kuro/electron"
> +    cp -r './deps/kuro/static' "$out/share/kuro/electron"
> +    cp -r './deps/kuro/src' "$out/share/kuro/electron"
> +    cp -r './deps/kuro/index.js' "$out/share/kuro/electron"
> +    cp -r './node_modules' "$out/share/kuro/electron"

Ok, I have switched to electron-builder now
