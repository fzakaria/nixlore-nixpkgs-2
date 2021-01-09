From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] far2l: 2019-12-14 -> 2020-12-30
Date: Sat, 09 Jan 2021 00:25:22 +0000
Message-ID: <108750.rc554259154@nixpkgs.nixlore.dev>
In-Reply-To: <108750.patch.b65937c8c492@nixpkgs.nixlore.dev>
References: <108750@nixpkgs.nixlore.dev> <108750.patch.b65937c8c492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108750#discussion_r554259154
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/far2l/default.nix b/pkgs/applications/misc/far2l/default.nix
> @@ -79,7 +69,7 @@ stdenv.mkDerivation rec {
>    enableParallelBuilding = true;
>  
>    meta = with stdenv.lib; {
> -    description = "An orthodox file manager";
> +    description = "Linux port of FAR Manager v2 (http://farmanager.com/)";
>      homepage = "https://github.com/elfmz/far2l";
>      license = licenses.gpl2;

Please update the license to either `licenses.gpl2Only` or `licenses.gpl2Plus`: https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206
