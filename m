From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.univers: init at 30.7.0
Date: Fri, 05 Aug 2022 23:43:29 +0000
Message-ID: <182562.rc939447866@nixpkgs.nixlore.dev>
In-Reply-To: <182562.patch.6f67f8505181@nixpkgs.nixlore.dev>
References: <182562@nixpkgs.nixlore.dev> <182562.patch.6f67f8505181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182562#discussion_r939447866
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/univers/default.nix b/pkgs/development/python-modules/univers/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-yM0SDBpkiZEbaZ0ugjiMwwUFKqZGbmh1JNlv5qvPAYo=";
> +  };
> +
> +  patches = [
> +    # Make tests work when not using virtualenv, can be dropped with the next version
> +    (fetchpatch {

Please mark this patch with a link to the relevant PR, so that we know when it is not needed anymore.
