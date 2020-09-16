From: "adamlwgriffiths" <adamlwgriffiths@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raylib: init at 3.5.0
Date: Wed, 16 Sep 2020 01:22:15 +0000
Message-ID: <98030.rc489105859@nixpkgs.nixlore.dev>
In-Reply-To: <98030.rc488736266@nixpkgs.nixlore.dev>
References: <98030@nixpkgs.nixlore.dev> <98030.rc488736266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98030#discussion_r489105859
X-GitHub-Login: adamlwgriffiths
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/raylib/default.nix b/pkgs/development/libraries/raylib/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  version = "3.0.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/raysan5/raylib/archive/3.0.0.tar.gz";
> +    sha256 = "164d1cc1710bb8e711a495e84cc585681b30098948d67d482e11dc37d2054eab";
> +  };
> +
> +  buildInputs = [ cmake alsaLib libX11 libXi libXcursor libXrandr libXinerama mesa libGLU glfw ];

I wasn't aware of the split. Thanks, will update.
