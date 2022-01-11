From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts-cjk: add missing serif font
Date: Tue, 11 Jan 2022 16:51:19 +0000
Message-ID: <145767.rc782344225@nixpkgs.nixlore.dev>
In-Reply-To: <145767.patch.bd8132ac625d@nixpkgs.nixlore.dev>
References: <145767@nixpkgs.nixlore.dev> <145767.patch.bd8132ac625d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145767#discussion_r782344225
X-GitHub-Login: 06kellyjac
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

Where is this 2.004 version listed?
