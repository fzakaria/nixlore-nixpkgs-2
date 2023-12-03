From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openxray: 1144-december-2021-rc1 -> 2188-november-2023-rc1
Date: Sun, 03 Dec 2023 20:26:28 +0000
Message-ID: <244426.rc1413200930@nixpkgs.nixlore.dev>
In-Reply-To: <244426.patch.362aba4b17a3@nixpkgs.nixlore.dev>
References: <244426@nixpkgs.nixlore.dev> <244426.patch.362aba4b17a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244426#discussion_r1413200930
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openxray/default.nix b/pkgs/games/openxray/default.nix
> @@ -49,20 +52,27 @@ stdenv.mkDerivation rec {
> [...]
>      description = "Improved version of the X-Ray Engine, the game engine used in the world-famous S.T.A.L.K.E.R. game series by GSC Game World";
>      homepage = "https://github.com/OpenXRay/xray-16/";
>      license = licenses.unfree // {
>        url = "https://github.com/OpenXRay/xray-16/blob/${version}/License.txt";
>      };
>      maintainers = with maintainers; [ OPNA2608 ];
> -    platforms = [ "x86_64-linux" "i686-linux" ];
> +    platforms = [ "x86_64-linux" "i686-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];

How about just linux+darwin?
