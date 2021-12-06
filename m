From: "hrhino" <hrhino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] driftnet: fix and cleanup
Date: Mon, 06 Dec 2021 20:42:37 +0000
Message-ID: <149124.rc763374590@nixpkgs.nixlore.dev>
In-Reply-To: <149124.patch.d98c11f92fef@nixpkgs.nixlore.dev>
References: <149124@nixpkgs.nixlore.dev> <149124.patch.d98c11f92fef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149124#discussion_r763374590
X-GitHub-Login: hrhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/driftnet/default.nix b/pkgs/tools/networking/driftnet/default.nix
> @@ -59,6 +60,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://github.com/deiv/driftnet";
>      maintainers = with maintainers; [ offline ];
>      platforms = platforms.linux ++ platforms.darwin;
> -    license = licenses.gpl2;
> +    license = licenses.gpl2Plus;

https://github.com/deiv/driftnet/blob/9ad8da4ae51752d90b747a6da79ebcac8a0b8a4a/src/options.c#L333-L337
