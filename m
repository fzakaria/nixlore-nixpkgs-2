From: "ylh" <ylh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vkquake: support darwin
Date: Wed, 03 Aug 2022 20:59:00 +0000
Message-ID: <183981.rc937133281@nixpkgs.nixlore.dev>
In-Reply-To: <183981.rc934086237@nixpkgs.nixlore.dev>
References: <183981@nixpkgs.nixlore.dev> <183981.rc934086237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183981#discussion_r937133281
X-GitHub-Login: ylh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/quakespasm/vulkan.nix b/pkgs/games/quakespasm/vulkan.nix
> @@ -53,7 +55,7 @@ stdenv.mkDerivation rec {
>        specialization constants, CPU/GPU parallelism and memory pooling.
>      '';
>  
> -    platforms = platforms.linux;
> -    maintainers = with maintainers; [ ];
> +    platforms = platforms.linux ++ [ "aarch64-darwin" ];

Oh, nice. Pushed accordingly.
