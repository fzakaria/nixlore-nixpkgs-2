From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_harfbuzz:_2.6.7_=E2=86=92_2.7.1?=
Date: Sun, 23 Aug 2020 19:14:54 +0000
Message-ID: <96105.rc475254528@nixpkgs.nixlore.dev>
In-Reply-To: <96105.patch.820b5f1c2abe@nixpkgs.nixlore.dev>
References: <96105@nixpkgs.nixlore.dev> <96105.patch.820b5f1c2abe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96105#discussion_r475254528
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/harfbuzz/default.nix b/pkgs/development/libraries/harfbuzz/default.nix
> @@ -71,12 +79,9 @@ stdenv.mkDerivation {
>  
>    meta = with stdenv.lib; {
>      description = "An OpenType text shaping engine";
> -    homepage = "http://www.freedesktop.org/wiki/Software/HarfBuzz";
> -    downloadPage = "https://www.freedesktop.org/software/harfbuzz/release/";
> +    homepage = "https://github.com/harfbuzz/harfbuzz";

The GH repo seems to point to https://harfbuzz.github.io/.
