From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sfxr-qt: 1.4.0 -> 1.5.0, add test
Date: Wed, 23 Mar 2022 02:32:13 +0000
Message-ID: <165009.rc832791576@nixpkgs.nixlore.dev>
In-Reply-To: <165009.patch.de3c63390d27@nixpkgs.nixlore.dev>
References: <165009@nixpkgs.nixlore.dev> <165009.patch.de3c63390d27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165009#discussion_r832791576
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sfxr-qt/test-export-square-wave/default.nix b/pkgs/applications/audio/sfxr-qt/test-export-square-wave/default.nix
> @@ -0,0 +1,10 @@
> +{ stdenv, sfxr-qt }:
> +
> +stdenv.mkDerivation {

Sounds like you want to use runCommand.
