From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.pyxbe: init at 0.0.2, python3Packages.angr: init at 9.0.5739
Date: Mon, 08 Mar 2021 20:21:13 +0000
Message-ID: <112434.rc589721628@nixpkgs.nixlore.dev>
In-Reply-To: <112434.rc573530225@nixpkgs.nixlore.dev>
References: <112434@nixpkgs.nixlore.dev> <112434.rc573530225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112434#discussion_r589721628
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cle/default.nix b/pkgs/development/python-modules/cle/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  checkInputs = [
> +    nose
> +    pytestCheckHook
> +  ];
> +
> +  # Place test binaries in the right location
> +  preCheck = ''
> +    cp -r ${binaries} /build/binaries

I think this directory is configurable so it shouldn't be hardcoded.
