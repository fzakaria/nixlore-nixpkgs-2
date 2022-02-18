From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ffcv: init at 0.0.3
Date: Fri, 18 Feb 2022 18:10:58 +0000
Message-ID: <160441.rc810234616@nixpkgs.nixlore.dev>
In-Reply-To: <160441.rc810157538@nixpkgs.nixlore.dev>
References: <160441@nixpkgs.nixlore.dev> <160441.rc810157538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160441#discussion_r810234616
X-GitHub-Login: samuela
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

Do you mean that I should move it to nativeBuildInputs? Or something else?
