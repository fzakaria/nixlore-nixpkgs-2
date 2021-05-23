From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdfonts-patcher: init at v2.1.0
Date: Sun, 23 May 2021 12:40:31 +0000
Message-ID: <124042.rc637540506@nixpkgs.nixlore.dev>
In-Reply-To: <124042.rc637452006@nixpkgs.nixlore.dev>
References: <124042@nixpkgs.nixlore.dev> <124042.rc637452006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124042#discussion_r637540506
X-GitHub-Login: ck3d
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

There is already a related issue, could you please add a link to https://github.com/ryanoasis/nerd-fonts/issues/484
