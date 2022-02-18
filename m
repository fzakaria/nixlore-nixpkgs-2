From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ffcv: init at 0.0.3
Date: Fri, 18 Feb 2022 16:30:51 +0000
Message-ID: <160441.rc810157538@nixpkgs.nixlore.dev>
In-Reply-To: <160441.patch.00dc6dd7e730@nixpkgs.nixlore.dev>
References: <160441@nixpkgs.nixlore.dev> <160441.patch.00dc6dd7e730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160441#discussion_r810157538
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffcv/default.nix b/pkgs/development/python-modules/ffcv/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +      --replace "'imgcat'," "" \
> +      --replace "'matplotlib'," "" \
> +      --replace "'psutil'," "" \
> +      --replace "'sklearn'," "" \
> +      --replace "'webdataset'," ""
> +  '';
> +
> +  buildInputs = [ pkgconfig libjpeg ];

I am not sure if pkgconfig the python package should go to nativeBuildInputs.
