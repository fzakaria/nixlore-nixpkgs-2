From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wikidpad: init wikidpad-master-2019-07-31
Date: Mon, 21 Jun 2021 23:18:13 +0000
Message-ID: <127724.rc655763561@nixpkgs.nixlore.dev>
In-Reply-To: <127724.rc655747575@nixpkgs.nixlore.dev>
References: <127724@nixpkgs.nixlore.dev> <127724.rc655747575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127724#discussion_r655763561
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wikidpad/default.nix b/pkgs/applications/misc/wikidpad/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    DIR="$( cd "$( dirname "''${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"
> +    cd -- "$DIR/.." || { echo cd failed; exit; }
> +    LD_LIBRARY_PATH="$LD_LIBRARY_PATH":"${lib.makeLibraryPath [ sqlite ]}" ${python.interpreter} WikidPad.py
> +    '';
> +
> +in stdenv.mkDerivation {
> +  pname = "wikidpad";
> +  version = "master-2019-07-31";

I named it after the master branch of the repository.
