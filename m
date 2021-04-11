From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv-4: 4.3.0 -> 4.5.2
Date: Sun, 11 Apr 2021 23:10:29 +0000
Message-ID: <119193.rc611259058@nixpkgs.nixlore.dev>
In-Reply-To: <119193.rc611258761@nixpkgs.nixlore.dev>
References: <119193@nixpkgs.nixlore.dev> <119193.rc611258761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119193#discussion_r611259058
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
> @@ -274,15 +335,15 @@ stdenv.mkDerivation {
>        "$out/lib/pkgconfig/opencv4.pc"
>    '';
>  
> -  hardeningDisable = [ "bindnow" "relro" ];
> +  # hardeningDisable = [ "bindnow" "relro" ];

I just commented it, I'll remove this line.
