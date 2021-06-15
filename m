From: "polygon" <polygon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Flowblade
Date: Tue, 15 Jun 2021 10:27:57 +0000
Message-ID: <126569.rc651659323@nixpkgs.nixlore.dev>
In-Reply-To: <126569.rc651383044@nixpkgs.nixlore.dev>
References: <126569@nixpkgs.nixlore.dev> <126569.rc651383044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126569#discussion_r651659323
X-GitHub-Login: polygon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlt-bindings/default.nix b/pkgs/development/python-modules/mlt-bindings/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  version = mlt.version;
> +  disabled = pythonOlder "3.7";
> +
> +  src = "${mlt}/lib/python${python.sourceVersion.major}.${python.sourceVersion.minor}/site-packages";
> +
> +  nativeBuildInputs = [ mlt ];
> +
> +  doCheck = false;

Removed completely after refactoring
