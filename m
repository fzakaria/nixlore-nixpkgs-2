From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qdigidoc: 4.2.11 -> 4.2.12
Date: Thu, 28 Jul 2022 07:11:09 +0000
Message-ID: <182767.rc931858412@nixpkgs.nixlore.dev>
In-Reply-To: <182767.rc928593369@nixpkgs.nixlore.dev>
References: <182767@nixpkgs.nixlore.dev> <182767.rc928593369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182767#discussion_r931858412
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/qdigidoc/default.nix b/pkgs/tools/security/qdigidoc/default.nix
> @@ -4,12 +4,12 @@
> [...]
> +  version = "4.2.12";
>  
>    src = fetchurl {
>      url =
> -      "https://github.com/open-eid/DigiDoc4-Client/releases/download/v${version}/qdigidoc4_${version}.110-1804.tar.xz";
> -    sha256 = "sha256-Sg6lFZeIJn3T/suDc5Z/kNqBf/sIV9c6EJJ0Nr0dwTM=";
> +      "https://github.com/open-eid/DigiDoc4-Client/releases/download/v${version}/qdigidoc4_${version}.118-1804.tar.xz";
> +    hash = "sha256-tdirhSEpBa1hnpau+bWP9Ioy44DLJHulSBx7xWl0hG4=";

I don't know - this was the download URL that was used in previous iterations of the derivations.

It seems the other tarball also builds without problems, so I'll use that one.
