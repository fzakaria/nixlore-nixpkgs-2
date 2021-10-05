From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] annotator: init at 1.0.0
Date: Tue, 05 Oct 2021 17:38:14 +0000
Message-ID: <140643.rc722465339@nixpkgs.nixlore.dev>
In-Reply-To: <140643.patch.82bd9b7c8bd2@nixpkgs.nixlore.dev>
References: <140643@nixpkgs.nixlore.dev> <140643.patch.82bd9b7c8bd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140643#discussion_r722465339
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/annotator/default.nix b/pkgs/applications/graphics/annotator/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +  python3,
> +  shared-mime-info,
> +  gtk3,
> +  glib,
> +  libgee,
> +  libhandy,
> +  libxml2,
> +}:

```suggestion
{ stdenv
, lib
, fetchFromGitHub
, nix-update-script
, vala
, meson
, ninja
, pkg-config
, pantheon
, gettext
, wrapGAppsHook
, python3
, shared-mime-info
, gtk3
, glib
, libgee
, libhandy
, libxml2
}:
```
