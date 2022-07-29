From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openxray: Remove multiplayer option, fix license URL
Date: Fri, 29 Jul 2022 22:53:47 +0000
Message-ID: <183447.rc933667129@nixpkgs.nixlore.dev>
In-Reply-To: <183447.patch.68354795449a@nixpkgs.nixlore.dev>
References: <183447@nixpkgs.nixlore.dev> <183447.patch.68354795449a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183447#discussion_r933667129
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openxray/default.nix b/pkgs/games/openxray/default.nix
> @@ -101,7 +60,7 @@ stdenv.mkDerivation rec {
>      description = "Improved version of the X-Ray Engine, the game engine used in the world-famous S.T.A.L.K.E.R. game series by GSC Game World";
>      homepage = "https://github.com/OpenXRay/xray-16/";
>      license = licenses.unfree // {
> -      url = "https://github.com/OpenXRay/xray-16/blob/xd_dev/License.txt";
> +      url = "https://github.com/OpenXRay/xray-16/blob/master/License.txt";

Maybe it would be better to tie it to the version, just in case it changes?

```suggestion
      url = "https://github.com/OpenXRay/xray-16/blob/${version}/License.txt";
```
