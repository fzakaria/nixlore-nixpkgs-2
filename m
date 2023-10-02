From: "mbalatsko" <mbalatsko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tsfresh: init at 0.20.1
Date: Mon, 02 Oct 2023 07:34:36 +0000
Message-ID: <257093.rc1342359893@nixpkgs.nixlore.dev>
In-Reply-To: <257093.rc1342324587@nixpkgs.nixlore.dev>
References: <257093@nixpkgs.nixlore.dev> <257093.rc1342324587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257093#discussion_r1342359893
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tsfresh/default.nix b/pkgs/development/python-modules/tsfresh/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +    repo = "tsfresh";
> +    rev = "v${version}";
> +    hash = "sha256-JmdP/6aTnuYsBRiRq9zZng3xNYhOdr9V8bp1trAv508=";
> +  };
> +
> +  patches = [
> +    # The pyscaffold is not a buil dependency but just a python project bootstrapping tool, so we do not need it
> +    ./remove-pyscaffold.patch

Should be better now, just removing one line ;-)
