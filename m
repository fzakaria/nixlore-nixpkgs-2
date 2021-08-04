From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autokey: 0.94.1 -> 0.95.10 and fix #118840
Date: Wed, 04 Aug 2021 15:06:29 +0000
Message-ID: <131165.rc682705791@nixpkgs.nixlore.dev>
In-Reply-To: <131165.patch.5ffda0d0ad15@nixpkgs.nixlore.dev>
References: <131165@nixpkgs.nixlore.dev> <131165.patch.5ffda0d0ad15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131165#discussion_r682705791
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/autokey/default.nix b/pkgs/applications/office/autokey/default.nix
> @@ -1,32 +1,56 @@
> [...]
>  
> -  # Note: no dependencies included for Qt GUI because Qt ui is poorly
> -  # maintained—see https://github.com/autokey/autokey/issues/51
> -
> -  buildInputs = [ wrapGAppsHook gobject-introspection gtksourceview3
> -    libappindicator-gtk3 libnotify ];
> +  buildInputs = [
> +    wrapGAppsHook

Isn't this nativeBuildInputs?
