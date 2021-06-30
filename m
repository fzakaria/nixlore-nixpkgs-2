From: "hrhino" <hrhino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakounePlugins.kak-idris: init at 2020-12-29
Date: Wed, 30 Jun 2021 00:41:23 +0000
Message-ID: <108409.rc661052261@nixpkgs.nixlore.dev>
In-Reply-To: <108409.patch.ec831b12a89a@nixpkgs.nixlore.dev>
References: <108409@nixpkgs.nixlore.dev> <108409.patch.ec831b12a89a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108409#discussion_r661052261
X-GitHub-Login: hrhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/plugins/kak-idris.nix b/pkgs/applications/editors/kakoune/plugins/kak-idris.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchFromGitHub, idris2, nodejs }:
> +stdenv.mkDerivation {
> +  name = "kak-idris";
> +  version = "2020-12-29";

I think `unstable-` prefix is used for non-released versions
