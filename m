From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqtail-math: init at 20201124
Date: Fri, 09 Apr 2021 06:34:30 +0000
Message-ID: <118837.rc610379697@nixpkgs.nixlore.dev>
In-Reply-To: <118837.patch.cf6d97a6e5c2@nixpkgs.nixlore.dev>
References: <118837@nixpkgs.nixlore.dev> <118837.patch.cf6d97a6e5c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118837#discussion_r610379697
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/coqtail-math/default.nix b/pkgs/development/coq-modules/coqtail-math/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  release."20201124".sha256 = "sha256-wd+Lh7dpAD4zfpyKuztDmSFEZo5ZiFrR8ti2jUCVvoQ=";
> +
> +  buildInputs = with coq.ocamlPackages; [ ocaml findlib ];
> +
> +  installFlags = "COQMF_COQLIB=$(out)/lib/coq/${coq.coq-version}";
> +
> +  meta = {
> +    license = licenses.lgpl3Plus;

```suggestion
    license = licenses.lgpl3Only;
```

The [LICENSE file](https://github.com/coq-community/coqtail-math/blob/master/LICENSE) reads:

> Coqtail is licensed under LGPL 3.0
