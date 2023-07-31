From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium,ungoogled-chromium: fix ofborg maintainer pings
Date: Mon, 31 Jul 2023 07:21:46 +0000
Message-ID: <245762.rc1278883596@nixpkgs.nixlore.dev>
In-Reply-To: <245762.patch.68c59791fb66@nixpkgs.nixlore.dev>
References: <245762@nixpkgs.nixlore.dev> <245762.patch.68c59791fb66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245762#discussion_r1278883596
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
> @@ -236,3 +234,9 @@ in stdenv.mkDerivation {
>      inherit chromeSrc sandboxExecutableName;
>    };
>  }
> +# the following is a complicated and long-winded variant of
> +# `inherit (chromium.browser) version`, with the added benifit

`s/benifit/benefit` (not that it matters though ;)
