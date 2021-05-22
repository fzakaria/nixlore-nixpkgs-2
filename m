From: "NomisIV" <NomisIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdfonts-patcher: init at v2.1.0
Date: Sat, 22 May 2021 22:49:12 +0000
Message-ID: <124042.rc637459234@nixpkgs.nixlore.dev>
In-Reply-To: <124042.rc637452006@nixpkgs.nixlore.dev>
References: <124042@nixpkgs.nixlore.dev> <124042.rc637452006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124042#discussion_r637459234
X-GitHub-Login: NomisIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/nerdfonts-patcher/default.nix b/pkgs/data/fonts/nerdfonts-patcher/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +assert (patchFont != null);
> +assert (fontName != null);
> +
> +stdenv.mkDerivation rec {
> +  pname = fontName + "-nerd-font";
> +  version = "v2.1.0";
> +  
> +  src = fetchFromGitHub {

I have tried this before, and it doesn't work. I think it comes down to the icon sets needing to be downloaded as well.
