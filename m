From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vkBasalt: init at 0.3.2.2
Date: Mon, 06 Jul 2020 04:04:33 +0000
Message-ID: <92401.rc449972976@nixpkgs.nixlore.dev>
In-Reply-To: <92401@nixpkgs.nixlore.dev>
References: <92401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92401#discussion_r449972976
X-GitHub-Login: kira-bruneau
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

I'm unsure whether `vkBasalt` should be used instead of `vkbasalt` in this commit.
