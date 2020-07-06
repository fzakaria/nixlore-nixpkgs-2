From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vkBasalt: init at 0.3.2.2
Date: Mon, 06 Jul 2020 06:24:07 +0000
Message-ID: <92401.rc450006414@nixpkgs.nixlore.dev>
In-Reply-To: <92401.rc449972976@nixpkgs.nixlore.dev>
References: <92401@nixpkgs.nixlore.dev> <92401.rc449972976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92401#discussion_r450006414
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/vkbasalt/default.nix b/pkgs/tools/graphics/vkbasalt/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, fetchFromGitHub
> +, glslang, meson, ninja, pkg-config
> +, libX11
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "vkbasalt";

Uppercase letters are fine here, even in the attrnames these days.
