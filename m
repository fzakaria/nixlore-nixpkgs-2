From: "koslambrou" <koslambrou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eddy: init at 1.2.1
Date: Thu, 11 Mar 2021 10:18:24 +0000
Message-ID: <115261.rc592234602@nixpkgs.nixlore.dev>
In-Reply-To: <115261.rc588910560@nixpkgs.nixlore.dev>
References: <115261@nixpkgs.nixlore.dev> <115261.rc588910560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115261#discussion_r592234602
X-GitHub-Login: koslambrou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/eddy/default.nix b/pkgs/applications/graphics/eddy/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    qt5.full
> +    python37Packages.setuptools
> +    python37Packages.rfc3987
> +    python37Packages.JPype1
> +    python37Packages.pyqt5
> +  ];
> +
> +  doCheck = false;

My comment on why tests are disabled:
`Tests fail with: ImportError: cannot import name 'QtXmlPatterns' from 'PyQt5'`

Is that enough ?
