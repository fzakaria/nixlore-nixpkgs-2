From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts-cjk: add missing serif font
Date: Tue, 11 Jan 2022 17:04:16 +0000
Message-ID: <145767.rc782355487@nixpkgs.nixlore.dev>
In-Reply-To: <145767.rc782344225@nixpkgs.nixlore.dev>
References: <145767@nixpkgs.nixlore.dev> <145767.rc782344225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145767#discussion_r782355487
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/noto-fonts/default.nix b/pkgs/data/fonts/noto-fonts/default.nix
> @@ -74,39 +111,14 @@ in
> [...]
> -    version = "2.001";
> -
> -    buildCommand = ''
> -      install -m444 -Dt $out/share/fonts/opentype/noto-cjk ${zip}/*.ttc
> -    '';
> +  noto-fonts-cjk-sans = mkNotoCJK {
> +    typeface = "Sans";
> +    version = "2.004";

In the [commit messages](https://github.com/googlefonts/noto-cjk/commits/main), the [README](https://github.com/googlefonts/noto-cjk/blob/main/Sans/NEWS.md), and probably also in the font file itself.
