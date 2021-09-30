From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.lustre-v6: init at 6.103.3
Date: Thu, 30 Sep 2021 06:03:31 +0000
Message-ID: <139755.rc719083185@nixpkgs.nixlore.dev>
In-Reply-To: <139755.r767424079@nixpkgs.nixlore.dev>
References: <139755@nixpkgs.nixlore.dev> <139755.r767424079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139755#discussion_r719083185
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ledit/default.nix b/pkgs/development/ocaml-modules/ledit/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    ocaml
> +    camlp5
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "http://pauillac.inria.fr/~ddr/ledit/";
> +    description = "A line editor, allowing to use shell commands with control characters like in emacs";
> +    license = lib.licenses.inria-ledit;

IANAL but I understand that ledit is distributed under the terms of the BSD-3 license.
