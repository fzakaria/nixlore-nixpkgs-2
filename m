From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Separate AdobeBlank-Regular.ttf from google-fonts package, moved to google-fonts.adobeBlank
Date: Sun, 15 Nov 2020 00:35:14 +0000
Message-ID: <103779.rc523509385@nixpkgs.nixlore.dev>
In-Reply-To: <103779.rc523394129@nixpkgs.nixlore.dev>
References: <103779@nixpkgs.nixlore.dev> <103779.rc523394129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103779#discussion_r523509385
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/google-fonts/default.nix b/pkgs/data/fonts/google-fonts/default.nix
> @@ -30,7 +30,11 @@ stdenv.mkDerivation {
>      rm -rv ofl/comfortaa/*.ttf \
>        ofl/mavenpro/*.ttf \
>        ofl/muli/*.ttf \
> -      ofl/oswald/*.ttf
> +      ofl/oswald/*.ttf \

You're right, I didn't realize I had left that in there.
