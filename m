From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_soupault:_4.4.0_=E2=86=92_4.5.0?=
Date: Mon, 08 May 2023 19:58:41 +0000
Message-ID: <225735.rc1187838275@nixpkgs.nixlore.dev>
In-Reply-To: <225735.rc1162807602@nixpkgs.nixlore.dev>
References: <225735@nixpkgs.nixlore.dev> <225735.rc1162807602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225735#discussion_r1187838275
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/soupault/camomile-2_0_0.nix b/pkgs/tools/typesetting/soupault/camomile-2_0_0.nix
> @@ -0,0 +1,31 @@
> [...]
> +  buildInputs = with ocamlPackages; [
> +    camlp-streams
> +    dune-site
> +  ];
> +
> +  meta = {
> +    license = lib.licenses.lgpl21;
> +  };

meta must be completed with at least license and maintainers and better also with description and homepage.
