From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eddy: init at 1.2.1
Date: Wed, 10 Mar 2021 23:25:07 +0000
Message-ID: <115261.rc591948606@nixpkgs.nixlore.dev>
In-Reply-To: <115261.rc588910567@nixpkgs.nixlore.dev>
References: <115261@nixpkgs.nixlore.dev> <115261.rc588910567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115261#discussion_r591948606
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/eddy/default.nix b/pkgs/applications/graphics/eddy/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    owner = "obdasystems";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "12j77bbva5py9bd57c80cmjvf8vll40h19n81h16lvv2r2r7jynh";
> +  };
> +
> +  propagatedBuildInputs = [
> +    qt5.full

See https://nixos.wiki/wiki/Qt

You want to use WrapQtApps here.
