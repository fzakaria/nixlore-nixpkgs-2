From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devito: init at unstable-2022-04-22
Date: Mon, 28 Mar 2022 12:46:25 +0000
Message-ID: <165484.rc836390038@nixpkgs.nixlore.dev>
In-Reply-To: <165484.rc836360733@nixpkgs.nixlore.dev>
References: <165484@nixpkgs.nixlore.dev> <165484.rc836360733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165484#discussion_r836390038
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/devito/default.nix b/pkgs/development/python-modules/devito/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    cgen
> +    click
> +    scipy
> +    cached-property
> +  ];
> +
> +  buildInputs = [ pytest-runner ];
> +

Actually, the package complains if pytest-runner is missing during the installation, maybe we could patch it out of the setup.py? Dunno.
