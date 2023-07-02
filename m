From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] catppuccin-sddm: init unstable-2022-12-03
Date: Sun, 02 Jul 2023 00:13:31 +0000
Message-ID: <240990.rc1249023691@nixpkgs.nixlore.dev>
In-Reply-To: <240990.rc1249011266@nixpkgs.nixlore.dev>
References: <240990@nixpkgs.nixlore.dev> <240990.rc1249011266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240990#discussion_r1249023691
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/sddm/sddm-catppuccin.nix b/pkgs/applications/display-managers/sddm/sddm-catppuccin.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  dontBuild = true;
> +  installPhase = ''
> +    mkdir -p $out/share/sddm/themes
> +    mv src/catppuccin-${flavor} $out/share/sddm/themes/catppuccin-${flavor}
> +  '';
> +
> +  src = fetchFromGitHub {

resolved in [517edfb](https://github.com/NixOS/nixpkgs/pull/240990/commits/517edfbaeaad7c040ffa212334e4584816f2a2d1)
