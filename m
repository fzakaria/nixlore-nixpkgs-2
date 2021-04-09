From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqtail-math: init at 20201124
Date: Fri, 09 Apr 2021 06:19:57 +0000
Message-ID: <118837.rc610373529@nixpkgs.nixlore.dev>
In-Reply-To: <118837.patch.cf6d97a6e5c2@nixpkgs.nixlore.dev>
References: <118837@nixpkgs.nixlore.dev> <118837.patch.cf6d97a6e5c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118837#discussion_r610373529
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/coqtail-math/default.nix b/pkgs/development/coq-modules/coqtail-math/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  defaultVersion = if versions.range "8.10" "8.12" coq.coq-version then "20201124" else null;
> +  release."20201124".rev    = "5c22c3d7dcd8cf4c47cf84a281780f5915488e9e";
> +  release."20201124".sha256 = "sha256-wd+Lh7dpAD4zfpyKuztDmSFEZo5ZiFrR8ti2jUCVvoQ=";
> +
> +  buildInputs = with coq.ocamlPackages; [ ocaml findlib ];
> +
> +  installFlags = "COQMF_COQLIB=$(out)/lib/coq/${coq.coq-version}";
> +

```suggestion
```

This is the default value, no need to repeat it.
