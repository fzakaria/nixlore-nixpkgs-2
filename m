From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: fixup musl support
Date: Sat, 22 Aug 2020 20:39:05 +0000
Message-ID: <96018.rc475136322@nixpkgs.nixlore.dev>
In-Reply-To: <96018.patch.ef91d1839055@nixpkgs.nixlore.dev>
References: <96018@nixpkgs.nixlore.dev> <96018.patch.ef91d1839055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96018#discussion_r475136322
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
> @@ -60,6 +60,9 @@ stdenv.mkDerivation rec {
>    ] ++ optionals stdenv.hostPlatform.isMusl [
>      ./quark_init_on_demand.patch
>      ./gobject_init_on_demand.patch
> +    ./fixup-musl-error.patch
> +    ./musl_flags_to_string.patch
> +    ./optional-deps.patch

Where do these patches come from? Were they submitted upstream? Can they be fetched from there?
