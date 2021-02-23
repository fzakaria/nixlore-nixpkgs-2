From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] grap: init at 1.3.1
Date: Tue, 23 Feb 2021 14:57:12 +0000
Message-ID: <114129.rc581106478@nixpkgs.nixlore.dev>
In-Reply-To: <114129.rc581100975@nixpkgs.nixlore.dev>
References: <114129@nixpkgs.nixlore.dev> <114129.rc581100975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114129#discussion_r581106478
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/grap/default.nix b/pkgs/tools/security/grap/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  configurePhase = ''
> +    ls $src
> +    mkdir build;
> +    cd build;
> +    cmake -DCMAKE_INSTALL_PREFIX=$prefix -DPYTHON_SITE_DIR=$out/${python3.sitePackages} ../src
> +  '';

How do I configure it to use the 'src' directory as the root of the cmake?
