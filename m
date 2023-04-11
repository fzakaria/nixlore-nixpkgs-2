From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_soupault:_4.4.0_=E2=86=92_4.5.0?=
Date: Tue, 11 Apr 2023 13:29:16 +0000
Message-ID: <225735.rc1162820332@nixpkgs.nixlore.dev>
In-Reply-To: <225735.rc1162807602@nixpkgs.nixlore.dev>
References: <225735@nixpkgs.nixlore.dev> <225735.rc1162807602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225735#discussion_r1162820332
X-GitHub-Login: toastal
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

I'm not maintaining it and this is temporary. But the license may be needed for auditing.
