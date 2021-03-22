From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fontconfig: Add CoreFoundation to buildInputs
Date: Mon, 22 Mar 2021 15:42:06 +0000
Message-ID: <98379.rc598839386@nixpkgs.nixlore.dev>
In-Reply-To: <98379.rc598778440@nixpkgs.nixlore.dev>
References: <98379@nixpkgs.nixlore.dev> <98379.rc598778440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98379#discussion_r598839386
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
> @@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [
>      expat
> -  ] ++ stdenv.lib.optional stdenv.isDarwin CoreFoundation;
> +  ] ++ lib.optional stdenv.isDarwin CoreFoundation;

Everything is allright now in the `staging` branch (see https://github.com/NixOS/nixpkgs/blob/staging/pkgs/development/libraries/fontconfig/default.nix). Probably there was a merge of different commit or something like that.
