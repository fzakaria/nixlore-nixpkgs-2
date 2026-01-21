From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Reduce netboot image
Date: Wed, 21 Jan 2026 16:28:38 +0000
Message-ID: <171666.rc2713360744@nixpkgs.nixlore.dev>
In-Reply-To: <171666.patch.772becb11f41@nixpkgs.nixlore.dev>
References: <171666@nixpkgs.nixlore.dev> <171666.patch.772becb11f41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171666#discussion_r2713360744
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/criu/default.nix b/pkgs/os-specific/linux/criu/default.nix
> @@ -75,7 +75,7 @@ stdenv.mkDerivation rec {
>      "CROSS_COMPILE=${stdenv.hostPlatform.config}-"
>    ]);
>  
> -  outputs = [ "out" "dev" "man" ];
> +  outputs = [ "out" "man" ];

No need to remove outputs...
