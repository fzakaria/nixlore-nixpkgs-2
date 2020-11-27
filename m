From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: gatt: new package
Date: Fri, 27 Nov 2020 17:59:30 +0000
Message-ID: <99669.rc531718946@nixpkgs.nixlore.dev>
In-Reply-To: <99669.patch.40f71959a9fe@nixpkgs.nixlore.dev>
References: <99669@nixpkgs.nixlore.dev> <99669.patch.40f71959a9fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99669#discussion_r531718946
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gatt-python/default.nix b/pkgs/development/python-modules/gatt-python/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  propagatedBuildInputs = [
> +    dbus-python
> +    pygobject3
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Bluetooth GATT SDK for Python";
> +    license = licenses.mit;

Please add homepage and yourself as a maintainer.
