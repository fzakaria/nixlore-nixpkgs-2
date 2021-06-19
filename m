From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua: support static only builds
Date: Sat, 19 Jun 2021 15:23:03 +0000
Message-ID: <127425.rc654808283@nixpkgs.nixlore.dev>
In-Reply-To: <127425.patch.8f8b8d5000e3@nixpkgs.nixlore.dev>
References: <127425@nixpkgs.nixlore.dev> <127425.patch.8f8b8d5000e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127425#discussion_r654808283
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/interpreter.nix b/pkgs/development/interpreters/lua-5/interpreter.nix
> @@ -38,7 +39,9 @@ self = stdenv.mkDerivation rec {
>  
>    inherit patches;
>  
> -  postPatch = lib.optionalString (!stdenv.isDarwin) ''
> +  inherit staticOnly;

is it really required ?
