From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ripe-atlas-tools: init at 2.3.0
Date: Sun, 21 Aug 2022 03:19:44 +0000
Message-ID: <155273.rc950780278@nixpkgs.nixlore.dev>
In-Reply-To: <155273.patch.8d06f4a651fe@nixpkgs.nixlore.dev>
References: <155273@nixpkgs.nixlore.dev> <155273.patch.8d06f4a651fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155273#discussion_r950780278
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ripe-atlas-tools/default.nix b/pkgs/tools/networking/ripe-atlas-tools/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  checkInputs = with python3.pkgs; [
> +    sphinx
> +    flake8
> +    pytestCheckHook
> +  ];
> +
> +  # TODO(raitobezarius): cannot import during tests ripe.atlas.cousteau/ripe.atlas.sagan, I do not know why.

Is the direcotry in source/PWD shadowing the importing? Try rm'ing it.
