From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Easier avahi/geoclue/libsecret disabling
Date: Fri, 03 Dec 2021 18:52:44 +0000
Message-ID: <148257.rc762170985@nixpkgs.nixlore.dev>
In-Reply-To: <148257.patch.2bd4a5d10dee@nixpkgs.nixlore.dev>
References: <148257@nixpkgs.nixlore.dev> <148257.patch.2bd4a5d10dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148257#discussion_r762170985
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/evince/default.nix b/pkgs/desktops/gnome/core/evince/default.nix
> @@ -20,7 +21,7 @@
>  , libspectre
>  , libarchive
>  , libhandy
> -, libsecret
> +, libsecret ? null

This should be done via ``withLibsecret ? false`` instead.
