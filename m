From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freetube: change electron to electron_22
Date: Thu, 31 Aug 2023 10:19:14 +0000
Message-ID: <252061.rc1311418869@nixpkgs.nixlore.dev>
In-Reply-To: <252061.patch.116205a3274e@nixpkgs.nixlore.dev>
References: <252061@nixpkgs.nixlore.dev> <252061.patch.116205a3274e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252061#discussion_r1311418869
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/freetube/default.nix b/pkgs/applications/video/freetube/default.nix
> @@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    postFixup = ''
> -    makeWrapper ${electron}/bin/electron $out/bin/${pname} \
> +    makeWrapper ${electron_22}/bin/electron $out/bin/${pname} \

For the future, could you please add a comment about matching the electron version with upstream to prevent breakage?
