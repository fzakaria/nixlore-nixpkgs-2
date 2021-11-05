From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Fri, 05 Nov 2021 18:24:08 +0000
Message-ID: <141883.rc743889408@nixpkgs.nixlore.dev>
In-Reply-To: <141883.rc743716116@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.rc743716116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r743889408
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyside6-tools/default.nix b/pkgs/development/python-modules/pyside6-tools/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    # Upstream has a crazy build system only geared towards producing binary
> +    # wheels distributed via pypi.  For this, they copy the `uic` and `rcc`
> +    # binaries to the wheel.
> +    #./remove_hacky_binary_copying.patch
> +  ];
> +
> +  postPatch = ''
> +    cd sources/${pname}

yepp, also in qtbase ... WIP
