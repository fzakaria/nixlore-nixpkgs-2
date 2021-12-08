From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Bibata cursors update
Date: Wed, 08 Dec 2021 00:53:52 +0000
Message-ID: <149496.rc764470791@nixpkgs.nixlore.dev>
In-Reply-To: <149496.patch.2d91877c3778@nixpkgs.nixlore.dev>
References: <149496@nixpkgs.nixlore.dev> <149496.patch.2d91877c3778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149496#discussion_r764470791
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clickgen/default.nix b/pkgs/development/python-modules/clickgen/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  pythonImportsCheck = [ "clickgen" ];
> +
> +  postInstall = ''
> +    install -m644 clickgen/xcursorgen.so $out/${python.sitePackages}/clickgen/xcursorgen.so
> +  '';
> +
> +  # Tests fail with ${bitmap_error}.

What does bitmap error mean?
