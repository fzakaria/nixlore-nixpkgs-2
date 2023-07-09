From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.experiment-utilities: init at 0.3.3
Date: Sun, 09 Jul 2023 20:42:20 +0000
Message-ID: <242506.rc1257539231@nixpkgs.nixlore.dev>
In-Reply-To: <242506.rc1257536735@nixpkgs.nixlore.dev>
References: <242506@nixpkgs.nixlore.dev> <242506.rc1257536735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242506#discussion_r1257539231
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qgrid/default.nix b/pkgs/development/python-modules/qgrid/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    # See https://github.com/quantopian/qgrid/pull/331
> +    (fetchpatch {
> +      url = "https://github.com/quantopian/qgrid/pull/331/commits/8cc50d5117d4208a9dd672418021c59898e2d1b2.patch";
> +      hash = "sha256-+NLz4yBUGUXKyukPVE4PehenPzjnfljR5RAX7CEtpV4=";
> +    })
> +  ];
> +
> +  doCheck = false;

I did not find an easy way to skip a specific test with the `unittest` backend.
Hence, I disabled them completely.
I added a comment.
