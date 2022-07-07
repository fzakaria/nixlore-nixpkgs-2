From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flatpak-builder: remove libdwarf dependency and fix tests
Date: Thu, 07 Jul 2022 17:44:10 +0000
Message-ID: <180554.rc916131541@nixpkgs.nixlore.dev>
In-Reply-To: <180554.patch.95f9a70b4814@nixpkgs.nixlore.dev>
References: <180554@nixpkgs.nixlore.dev> <180554.patch.95f9a70b4814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180554#discussion_r916131541
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/flatpak-builder/default.nix b/pkgs/development/tools/flatpak-builder/default.nix
> @@ -32,7 +32,7 @@
>  , gnutar
>  , json-glib
>  , libcap
> -, libdwarf
> +, libdwarf_0_4

`libdwarf` is not even used any more: https://github.com/flatpak/flatpak-builder/commit/ee8b921e9169e3f46a5e0e62b2bc583ecebdfe96
