From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparrow: init at 1.6.4
Date: Thu, 28 Apr 2022 09:43:22 +0000
Message-ID: <167727.rc860692890@nixpkgs.nixlore.dev>
In-Reply-To: <167727.patch.4c5591606cf0@nixpkgs.nixlore.dev>
References: <167727@nixpkgs.nixlore.dev> <167727.patch.4c5591606cf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167727#discussion_r860692890
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/sparrow/openimajgrabber.nix b/pkgs/applications/blockchains/sparrow/openimajgrabber.nix
> @@ -0,0 +1,37 @@
> [...]
> +    sha256 = "0dyk9qrqgllfiwfacxgy8widwjadaiv6qs36qiixk427i3d7zdg0";
> +  };
> +
> +  buildInputs = [ libv4l ];
> +
> +  buildPhase = ''
> +    pushd hardware/core-video-capture/src-native/linux
> +    g++ -fPIC -g -c OpenIMAJGrabber.cpp

Please add a comment that these build instructions come from `build.sh`
