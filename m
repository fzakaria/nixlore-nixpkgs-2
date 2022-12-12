From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jtdx: init at 159
Date: Mon, 12 Dec 2022 18:21:38 +0000
Message-ID: <188003.rc1046219516@nixpkgs.nixlore.dev>
In-Reply-To: <188003.patch.300da0e8684b@nixpkgs.nixlore.dev>
References: <188003@nixpkgs.nixlore.dev> <188003.patch.300da0e8684b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188003#discussion_r1046219516
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/jtdx/default.nix b/pkgs/applications/radio/jtdx/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    sha256 = "sha256-5KlFBlzG3hKFFGO37c+VN+FvZKSnTQXvSorB+Grns8w=";
> +  };
> +
> +  nativeBuildInputs = [
> +    asciidoc asciidoctor autoconf automake cmake docbook_xsl gfortran libtool
> +    qttools texinfo wrapQtAppsHook libsForQt5.qtwebsockets
> +  ];
> +  buildInputs = [ fftw fftwFloat libusb1 qtbase qtmultimedia qtserialport boost jtdxhamlib ];

Is it absolutely necessary to use the jtdxhamlib? AIUI, this was forked due to changes in hamlib 4 - have you tried this with hamlib 3? Both hamlib3 and hamlib 4 are in nixpkgs.
