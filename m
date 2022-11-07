From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fuzzel: 1.7.0 -> 1.8.1 and librsvg -> nanosvg
Date: Mon, 07 Nov 2022 15:53:33 +0000
Message-ID: <198476.rc1015593388@nixpkgs.nixlore.dev>
In-Reply-To: <198476.patch.d66cba58ada3@nixpkgs.nixlore.dev>
References: <198476@nixpkgs.nixlore.dev> <198476.patch.d66cba58ada3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198476#discussion_r1015593388
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/fuzzel/default.nix b/pkgs/applications/misc/fuzzel/default.nix
> @@ -51,22 +50,21 @@ stdenv.mkDerivation rec {
> [...]
>  
>    meta = with lib; {
>      description = "Wayland-native application launcher, similar to rofi’s drun mode";
>      homepage = "https://codeberg.org/dnkl/fuzzel";
> -    license = licenses.mit;
> -    maintainers = with maintainers; [ fionera polykernel ];
> +    license = with licenses; [ mit zlib ];
> +    maintainers = with maintainers; [ fionera polykernel erikrodrgz ];

It seems that you need to add yourself to `maintainers-list.nix` file.
