From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ffcv: init at 0.0.3
Date: Fri, 18 Feb 2022 18:44:01 +0000
Message-ID: <160441.rc810256512@nixpkgs.nixlore.dev>
In-Reply-To: <160441.rc810157538@nixpkgs.nixlore.dev>
References: <160441@nixpkgs.nixlore.dev> <160441.rc810157538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160441#discussion_r810256512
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

Yeah, I think we want to move pkgconfig into nativeBuildInputs.
