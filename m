From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ocamlPackages.domain-local-await:_0.2.0_?= =?utf-8?q?=E2=86=92_0.2.1;_ocamlPackages.thread-table:_init_at_0.1.0?=
Date: Fri, 23 Jun 2023 04:22:35 +0000
Message-ID: <238937.rc1239305749@nixpkgs.nixlore.dev>
In-Reply-To: <238937.rc1238579546@nixpkgs.nixlore.dev>
References: <238937@nixpkgs.nixlore.dev> <238937.rc1238579546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238937#discussion_r1239305749
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/thread-table/default.nix b/pkgs/development/ocaml-modules/thread-table/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/ocaml-multicore/${pname}/releases/download/${version}/${pname}-${version}.tbz";
> +    sha256 = "d84BwC9W5udWJgYuaQwmA1e2d6uk0v210M7nK72VjXs=";
> +  };
> +
> +  checkInputs = [
> +    mdx
> +  ];

Great catch! I didn’t have it in `domain-local-await` either (I ran `cp domain-local-await/default.nix thread-table/`).
