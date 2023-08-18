From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bamtools: init at 2.5.2
Date: Fri, 18 Aug 2023 13:09:04 +0000
Message-ID: <249755.rc1298433987@nixpkgs.nixlore.dev>
In-Reply-To: <249755.rc1297662207@nixpkgs.nixlore.dev>
References: <249755@nixpkgs.nixlore.dev> <249755.rc1297662207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249755#discussion_r1298433987
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/bamtools/default.nix b/pkgs/applications/science/biology/bamtools/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  ];
> +
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "C++ API & command-line toolkit for working with BAM data";
> +    homepage = "https://github.com/pezmaster31/bamtools";
> +    changelog = "https://github.com/pezmaster31/bamtools/releases/tag/${finalAttrs.src.rev}";

Thanks for your review!

I'm not sure if this package is the same, but I prefer `src.rev` to `prefix + version` because sometimes they tag a release with a prefix once but not in another release.
