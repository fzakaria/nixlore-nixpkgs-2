From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.fuzzy-app-search: init at 4
Date: Mon, 01 Feb 2021 00:40:36 +0000
Message-ID: <110017.rc567511794@nixpkgs.nixlore.dev>
In-Reply-To: <110017.patch.b5fed71c86e5@nixpkgs.nixlore.dev>
References: <110017@nixpkgs.nixlore.dev> <110017.patch.b5fed71c86e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110017#discussion_r567511794
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/fuzzy-app-search/default.nix b/pkgs/desktops/gnome-3/extensions/fuzzy-app-search/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "gnome-shell-extension-fuzzy-app-search";
> +  version = "4";
> +
> +  src = fetchFromGitLab {
> +    owner = "Czarlie";
> +    repo = "gnome-fuzzy-app-search";
> +    rev = "da9c15d39958d9c3b38df3b616fd40b85aed24e5";

https://gitlab.com/Czarlie/gnome-fuzzy-app-search/-/issues/3
