From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Added vim svelte plugins
Date: Mon, 10 Jan 2022 22:36:12 +0000
Message-ID: <154341.rc781626539@nixpkgs.nixlore.dev>
In-Reply-To: <154341.patch.6880b510e41d@nixpkgs.nixlore.dev>
References: <154341@nixpkgs.nixlore.dev> <154341.patch.6880b510e41d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154341#discussion_r781626539
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
> @@ -879,6 +879,30 @@ final: prev:
> [...]
> +  coc-svelte = buildVimPluginFrom2Nix {
> +    pname = "coc-svelte";
> +    version = "2021-11-27";
> +    src = fetchFromGitHub {
> +      owner = "coc-extensions";
> +      repo = "coc-svelte";
> +      rev = "5743da35da727ce8bf8a8b9733ee7ff61d476b4e";
> +      sha256 = "1467b0bfnn8scgni405xfsj3zk8vfgj44mnm1lvr9ir696r2gmp0";

```suggestion
      sha256 = "0p941kcqnv4wgcybmhnpzrvxm2y9d2fkd4n186zav7mwfzn736jq";
```

```
error: hash mismatch in fixed-output derivation '/nix/store/i7qk6m2wq2ii5bs5qjnwx2rrzrlsq448-source.drv':
         specified: sha256-4NYnskkmx5Q3DdVWQuRzG80/pHa9ABLtYxpZ6xZYx5A=
            got:    sha256-WJpx7He8nq2+QcGSNp1oyYvad/7Xwro8e5xsi9kMJF0=
error: 1 dependencies of derivation '/nix/store/hmsmml5hccgbfck8j4snzq7gvnpqyijy-vimplugin-vim-svelte.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mh26qzidsxnqcklddahz4ba9ndhasd2n-review-shell.drv' failed to build
```
