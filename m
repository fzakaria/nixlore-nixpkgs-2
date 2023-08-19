From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fallout-ce: init at 1.0.0
Date: Sat, 19 Aug 2023 14:36:27 +0000
Message-ID: <239450.rc1299204949@nixpkgs.nixlore.dev>
In-Reply-To: <239450.rc1298096154@nixpkgs.nixlore.dev>
References: <239450@nixpkgs.nixlore.dev> <239450.rc1298096154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239450#discussion_r1299204949
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fallout-ce/build.nix b/pkgs/games/fallout-ce/build.nix
> @@ -0,0 +1,77 @@
> [...]
> +      --replace "{fpattern_SOURCE_DIR}" "${fpattern}/include" \
> +      --replace "$/nix/" "/nix/"
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -D ${pname} $out/bin/${pname}-unwrapped

@peterhoeg moved to libexec
