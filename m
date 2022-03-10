From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hydrus: 474 -> 477
Date: Thu, 10 Mar 2022 12:54:22 +0000
Message-ID: <163210.rc823687355@nixpkgs.nixlore.dev>
In-Reply-To: <163210.patch.dc07aeb38ddb@nixpkgs.nixlore.dev>
References: <163210@nixpkgs.nixlore.dev> <163210.patch.dc07aeb38ddb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163210#discussion_r823687355
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-material/mkdocs-material-extensions.nix b/pkgs/development/python-modules/mkdocs-material/mkdocs-material-extensions.nix
> @@ -0,0 +1,26 @@
> [...]
> +  # Doesn't seem to actually be an importable module, but I have no idea how it works in that case
> +  #pythonImportsCheck = [ ];
> +
> +  meta = with lib; {
> +    description = "Markdown extension resources for MkDocs Material";
> +    homepage = "https://github.com/facelessuser/mkdocs-material-extensions";
> +    license = licenses.mit;
> +    platforms = platforms.unix;

```suggestion
```
