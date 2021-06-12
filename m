From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {box2d,liblangtag}: enable on darwin
Date: Sat, 12 Jun 2021 15:31:48 +0000
Message-ID: <126643.rc650404503@nixpkgs.nixlore.dev>
In-Reply-To: <126643.rc650388885@nixpkgs.nixlore.dev>
References: <126643@nixpkgs.nixlore.dev> <126643.rc650388885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126643#discussion_r650404503
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/liblangtag/default.nix b/pkgs/development/libraries/liblangtag/default.nix
> @@ -1,16 +1,15 @@
> [...]
> -  src = fetchFromBitbucket {
> -    owner = "tagoh";
> -    repo = pname;
> -    rev = version;
> -    sha256 = "10rycs8xrxzf9frzalv3qx8cs1jcildhrr4imzxdmr9f4l585z96";
> +  # Artifact tarball contains lt-localealias.h needed for darwin
> +  src = fetchurl {
> +    url = "https://bitbucket.org/tagoh/liblangtag/downloads/liblangtag-0.6.3.tar.bz2";

Absolutely, yes
