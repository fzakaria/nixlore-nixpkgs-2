From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nice-dcv-client: init at 2020.2.1737-1
Date: Sun, 06 Dec 2020 21:57:08 +0000
Message-ID: <103939.rc537132472@nixpkgs.nixlore.dev>
In-Reply-To: <103939.patch.7e8e71f73e37@nixpkgs.nixlore.dev>
References: <103939@nixpkgs.nixlore.dev> <103939.patch.7e8e71f73e37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103939#discussion_r537132472
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/nice-dcv-client/default.nix b/pkgs/applications/networking/remote/nice-dcv-client/default.nix
> @@ -0,0 +1,70 @@
> +{ stdenv, fetchurl, patchelf, bash,  glib
> +  , libX11, gst_all_1, sqlite, epoxy, pango, cairo, gdk-pixbuf, e2fsprogs, libkrb5, libva, openssl
> +  , pcsclite, gtk3, libselinux, libxml2
> +  , python3Packages
> +  , cpio
> +}:

```suggestion
{ stdenv, fetchurl, patchelf, bash, glib
, libX11, gst_all_1, sqlite, epoxy, pango, cairo, gdk-pixbuf, e2fsprogs, libkrb5, libva, openssl
, pcsclite, gtk3, libselinux, libxml2, python3Packages, cpio
}:
```
