From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-aravis: init at 0.5
Date: Sun, 01 Dec 2024 07:58:46 +0000
Message-ID: <231866.rc1864773659@nixpkgs.nixlore.dev>
In-Reply-To: <231866.patch.82384915e79e@nixpkgs.nixlore.dev>
References: <231866@nixpkgs.nixlore.dev> <231866.patch.82384915e79e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231866#discussion_r1864773659
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-aravis/default.nix b/pkgs/development/python-modules/python-aravis/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  ];
> +
> +  preBuild = ''
> +    # Override make_deb.py so that it doesn't try to call git
> +    echo "import aravis" > make_deb.py
> +    echo "DEBVERSION=aravis.__version__" >> make_deb.py
> +  '';
> +

Please enable checks or explain why they are disabled.
