From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add fcitx5
Date: Thu, 24 Dec 2020 15:07:37 +0000
Message-ID: <104658.rc548554280@nixpkgs.nixlore.dev>
In-Reply-To: <104658.patch.5409030ea1a8@nixpkgs.nixlore.dev>
References: <104658@nixpkgs.nixlore.dev> <104658.patch.5409030ea1a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104658#discussion_r548554280
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-gtk.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-gtk.nix
> @@ -0,0 +1,47 @@
> [...]
> +, gobject-introspection
> +, gtk2
> +, gtk3
> +, withGTK2 ? false
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "fcitx5-gtk";
> +

```suggestion
```
