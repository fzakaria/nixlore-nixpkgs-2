From: "sei40kr" <sei40kr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sumneko-lua-language-server: 2.6.0 -> 2.6.4
Date: Thu, 10 Feb 2022 14:24:14 +0000
Message-ID: <156493.rc803726498@nixpkgs.nixlore.dev>
In-Reply-To: <156493.rc801643193@nixpkgs.nixlore.dev>
References: <156493@nixpkgs.nixlore.dev> <156493.rc801643193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156493#discussion_r803726498
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sumneko-lua-language-server/default.nix b/pkgs/development/tools/sumneko-lua-language-server/default.nix
> @@ -4,13 +4,13 @@ let
>  in
>  stdenv.mkDerivation rec {
>    pname = "sumneko-lua-language-server";
> -  version = "2.6.0";
> +  version = "2.6.1";

@michaeladler Thanks. I've fixed it by updating the version to 2.6.4.
