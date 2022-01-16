From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts-cjk: add missing serif font
Date: Sun, 16 Jan 2022 17:17:31 +0000
Message-ID: <145767.rc785471197@nixpkgs.nixlore.dev>
In-Reply-To: <145767.rc784713371@nixpkgs.nixlore.dev>
References: <145767@nixpkgs.nixlore.dev> <145767.rc784713371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145767#discussion_r785471197
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/noto-fonts/default.nix b/pkgs/data/fonts/noto-fonts/default.nix
> @@ -61,6 +60,44 @@ let
> [...]
> +    stdenvNoCC.mkDerivation {
> +      pname = "noto-fonts-cjk-${lib.toLower typeface}";
> +      inherit version;
> +
> +      src = fetchFromGitHub {
> +        owner = "googlefonts";
> +        repo = "noto-cjk";
> +        rev = "9f7f3c38eab63e1d1fddd8d50937fe4f1eacdb1d";

I made `rev` and `sha256` parameters to `mkNotoCJK`.
