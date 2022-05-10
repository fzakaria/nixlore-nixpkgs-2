From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimx: fix build
Date: Tue, 10 May 2022 13:30:53 +0000
Message-ID: <172334.rc869239787@nixpkgs.nixlore.dev>
In-Reply-To: <172334.patch.fd8414512baa@nixpkgs.nixlore.dev>
References: <172334@nixpkgs.nixlore.dev> <172334.patch.fd8414512baa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172334#discussion_r869239787
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gimx/default.nix b/pkgs/games/gimx/default.nix
> @@ -16,9 +16,9 @@ in stdenv.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "matlo";
>      repo = "GIMX";
> -    rev = "v${version}";
> +    rev = "58d2098dce75ed4c90ae649460d3a7a150f4ef0a";

Please update version.
