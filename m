From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.fuzzy-app-search: init at 4
Date: Sat, 13 Feb 2021 14:22:57 +0000
Message-ID: <110017.rc575672552@nixpkgs.nixlore.dev>
In-Reply-To: <110017.rc567511794@nixpkgs.nixlore.dev>
References: <110017@nixpkgs.nixlore.dev> <110017.rc567511794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110017#discussion_r575672552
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

Sure, thanks for the contribution.
