From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuXmv: init at 2.0.0
Date: Tue, 15 Mar 2022 10:22:25 +0000
Message-ID: <164195.rc826804228@nixpkgs.nixlore.dev>
In-Reply-To: <164195.patch.b39792d14142@nixpkgs.nixlore.dev>
References: <164195@nixpkgs.nixlore.dev> <164195.patch.b39792d14142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164195#discussion_r826804228
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/nuXmv/default.nix b/pkgs/applications/science/logic/nuXmv/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "nuXmv";
> +  version = "2.0.0";
> +
> +  src = fetchurl {
> +    url = "https://es-static.fbk.eu/tools/nuxmv/downloads/nuXmv-2.0.0-linux64.tar.gz";

```suggestion
    url = "https://es-static.fbk.eu/tools/nuxmv/downloads/nuXmv-${version}-linux64.tar.gz";
```
