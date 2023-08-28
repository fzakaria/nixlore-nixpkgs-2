From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klayout: fix cross
Date: Mon, 28 Aug 2023 17:31:18 +0000
Message-ID: <247446.rc1307714258@nixpkgs.nixlore.dev>
In-Reply-To: <247446.patch.51124431809d@nixpkgs.nixlore.dev>
References: <247446@nixpkgs.nixlore.dev> <247446.patch.51124431809d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247446#discussion_r1307714258
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/klayout/default.nix b/pkgs/applications/misc/klayout/default.nix
> @@ -24,12 +26,16 @@ mkDerivation rec {
>      perl
>      python3
>      ruby
> +    qtbase.dev
> +    qtmultimedia.dev
> +    qtxmlpatterns.dev
> +    qttools.dev

the dev output is chosen by stdenv so no need to repeat it
