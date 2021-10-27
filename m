From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zld: init at 1.3.3
Date: Wed, 27 Oct 2021 20:47:47 +0000
Message-ID: <143211.rc737834831@nixpkgs.nixlore.dev>
In-Reply-To: <143211.patch.f7d8759532b0@nixpkgs.nixlore.dev>
References: <143211@nixpkgs.nixlore.dev> <143211.patch.f7d8759532b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143211#discussion_r737834831
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/zld/default.nix b/pkgs/development/tools/zld/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, lib, fetchzip }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "zld";
> +  version = "1.3.3";
> +  src = fetchzip {
> +    url = "https://github.com/michaeleisel/zld/releases/download/${version}/zld.zip";

Please compile the project.
