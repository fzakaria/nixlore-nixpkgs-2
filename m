From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Fri, 05 Nov 2021 14:36:30 +0000
Message-ID: <141883.rc743716116@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.4bdf5c54820e@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.4bdf5c54820e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r743716116
X-GitHub-Login: SuperSandro2000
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

This should probably be replaced with sourceRoot.
