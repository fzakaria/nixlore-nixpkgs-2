From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.lambdapi: init at 2.2.1
Date: Fri, 09 Sep 2022 19:35:41 +0000
Message-ID: <190409.rc967405223@nixpkgs.nixlore.dev>
In-Reply-To: <190409.patch.8bb35ead835d@nixpkgs.nixlore.dev>
References: <190409@nixpkgs.nixlore.dev> <190409.patch.8bb35ead835d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190409#discussion_r967405223
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/pratter/default.nix b/pkgs/development/ocaml-modules/pratter/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "An extended Pratt parser";
> +    homepage = "https://github.com/gabrielhdt/pratter";
> +    license = licenses.bsd3;
> +    changelog = "https://github.com/gabrielhdt/pratter/raw/${version}/CHANGELOG.md";
> +    maintainers = with maintainer; [ bcdarwin ];

```suggestion
    maintainers = with maintainers; [ bcdarwin ];
```
