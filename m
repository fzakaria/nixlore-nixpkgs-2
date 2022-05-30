From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Build offline documentation of python3.pkgs.pydantic
Date: Mon, 30 May 2022 01:59:05 +0000
Message-ID: <175349.rc884367285@nixpkgs.nixlore.dev>
In-Reply-To: <175349.patch.da814333e900@nixpkgs.nixlore.dev>
References: <175349@nixpkgs.nixlore.dev> <175349.patch.da814333e900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175349#discussion_r884367285
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mdx-truly-sane-lists/default.nix b/pkgs/development/python-modules/mdx-truly-sane-lists/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pythonImportsCheck = [ "mdx_truly_sane_lists" ];
> +
> +  checkPhase = ''
> +    python mdx_truly_sane_lists/tests.py
> +  '';
> +
> +  meta = with lib; {
> +    description = "An extension for Python-Markdown that makes lists truly sane.";

```suggestion
    description = "Extension for Python-Markdown that makes lists truly sane";
```
