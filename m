From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ludusavi: init at 0.15.0
Date: Sun, 11 Sep 2022 20:07:45 +0000
Message-ID: <190834.rc967881914@nixpkgs.nixlore.dev>
In-Reply-To: <190834.patch.207e7e254e25@nixpkgs.nixlore.dev>
References: <190834@nixpkgs.nixlore.dev> <190834.patch.207e7e254e25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190834#discussion_r967881914
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/ludusavi/default.nix b/pkgs/applications/backup/ludusavi/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  cargoHash = "sha256-CPbGCcPtJt0ZqKNLv8WRRucMCJ8a5xXk5X5FLoqbmNA=";
> +  cargoDepsName = pname;
> +  nativeBuildInputs = [ cmake pkg-config ];
> +  buildInputs = [ freetype expat libX11 xorg.libxcb xorg.libXcursor xorg.libXrandr xorg.libXi fontconfig];
> +
> +  meta = with lib; {
> +    description = "Backup tool for PC game saves";
> +    homepage = "https://github.com/mtkennerly/ludusavi";

```suggestion
    homepage = "https://github.com/mtkennerly/ludusavi";
    changelog = "https://github.com/mtkennerly/ludusavi/blob/v${version}/CHANGELOG.md";
```
