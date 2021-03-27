From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Sat, 27 Mar 2021 16:04:45 +0000
Message-ID: <112477.rc602736320@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc602702880@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc602702880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r602736320
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/mix-release.nix b/pkgs/development/beam-modules/mix-release.nix
> @@ -0,0 +1,92 @@
> [...]
> +    runHook preInstall
> +
> +    mix release --no-deps-check --path "$out"
> +
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''

I have never used `disallowedReferences` before and therefore I am not exactly sure when it kicks in.
