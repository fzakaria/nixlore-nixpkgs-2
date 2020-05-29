From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.diagrams: init at 0.12.0
Date: Fri, 29 May 2020 09:00:53 +0000
Message-ID: <89127.rc432351556@nixpkgs.nixlore.dev>
In-Reply-To: <89127.patch.f9c57ffd122b@nixpkgs.nixlore.dev>
References: <89127@nixpkgs.nixlore.dev> <89127.patch.f9c57ffd122b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89127#discussion_r432351556
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/diagrams/default.nix b/pkgs/development/python-modules/diagrams/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ];
> +
> +  # add image resources to build
> +  postInstall = ''
> +    cp -r resources $out/${python.sitePackages}/
> +  '';
> +
> +  # tests not included with PyPi Release

Can you ask the project to distribute them?
