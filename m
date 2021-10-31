From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pulsectl-asyncio: init at 0.2.0
Date: Sun, 31 Oct 2021 13:16:44 +0000
Message-ID: <143906.rc739809872@nixpkgs.nixlore.dev>
In-Reply-To: <143906.patch.2d79874974f2@nixpkgs.nixlore.dev>
References: <143906@nixpkgs.nixlore.dev> <143906.patch.2d79874974f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143906#discussion_r739809872
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pulsectl-asyncio/default.nix b/pkgs/development/python-modules/pulsectl-asyncio/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-qBMIH/HOnt9SXrnrGtZTG4fOb0fftR7mBaU7K4mcYvo=";
> +  };
> +
> +  propagatedBuildInputs = [ pulsectl ];
> +
> +  meta = with lib; {

All packages need a maintainer. There's no special commitment required or anything so definitely add yourself! :)
