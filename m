From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tuna: init at 0.15
Date: Mon, 21 Jun 2021 12:51:50 +0000
Message-ID: <127656.rc655348539@nixpkgs.nixlore.dev>
In-Reply-To: <127656.patch.3d7629eba8ba@nixpkgs.nixlore.dev>
References: <127656@nixpkgs.nixlore.dev> <127656.patch.3d7629eba8ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127656#discussion_r655348539
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-ethtool/default.nix b/pkgs/development/python-modules/python-ethtool/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  buildInputs = [ libnl ];
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  meta = with lib; {
> +    description = "Python bindings for the ethtool kernel interface";
> +    homepage = "https://github.com/fedora-python/python-ethtool";
> +    license = licenses.gpl2Plus;

Missing maintainer.
