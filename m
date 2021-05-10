From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome:_Package_all_the_Gnome_extensions_?= =?utf-8?q?=E2=80=A6_again=3F!?=
Date: Mon, 10 May 2021 09:33:48 +0000
Message-ID: <118232.rc629212545@nixpkgs.nixlore.dev>
In-Reply-To: <118232.r655443755@nixpkgs.nixlore.dev>
References: <118232@nixpkgs.nixlore.dev> <118232.r655443755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118232#discussion_r629212545
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/buildGnomeExtension.nix b/pkgs/desktops/gnome-3/extensions/buildGnomeExtension.nix
> @@ -0,0 +1,42 @@
> [...]
> +    # and can always be found in the metadata.json of every extension.
> +      uuid
> +    , name
> +    , pname
> +    , description
> +    # extensions.gnome.org extension URL
> +    , link
> +    , version

Mention this is an integer?
