From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] megapixels: 0.15.0 -> 0.16.0
Date: Tue, 13 Apr 2021 10:59:03 +0000
Message-ID: <119313.rc612343083@nixpkgs.nixlore.dev>
In-Reply-To: <119313.rc612327484@nixpkgs.nixlore.dev>
References: <119313@nixpkgs.nixlore.dev> <119313.rc612327484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119313#discussion_r612343083
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/megapixels/default.nix b/pkgs/applications/graphics/megapixels/default.nix
> @@ -26,12 +26,12 @@ let
>  in
>  stdenv.mkDerivation rec {
>    pname = "megapixels";
> -  version = "0.15.0";
> +  version = "0.16.0";
>  
>    src = fetchgit {

Oh cool, didn't know such a fetcher was added. Will adjust it.
