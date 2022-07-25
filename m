From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qdigidoc: 4.2.11 -> 4.2.12
Date: Mon, 25 Jul 2022 08:17:59 +0000
Message-ID: <182767.rc928593369@nixpkgs.nixlore.dev>
In-Reply-To: <182767.patch.f32369b2b69c@nixpkgs.nixlore.dev>
References: <182767@nixpkgs.nixlore.dev> <182767.patch.f32369b2b69c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182767#discussion_r928593369
X-GitHub-Login: klemensn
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

Why not https://github.com/open-eid/DigiDoc4-Client/releases/download/v4.2.12/qdigidoc4-4.2.12.tar.gz?
What are the differences between these tarballs?
