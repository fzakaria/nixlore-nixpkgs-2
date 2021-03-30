From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "pyre: remove"
Date: Tue, 30 Mar 2021 07:59:45 +0000
Message-ID: <118014.rc603869262@nixpkgs.nixlore.dev>
In-Reply-To: <118014.patch.6116627d28d3@nixpkgs.nixlore.dev>
References: <118014@nixpkgs.nixlore.dev> <118014.patch.6116627d28d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118014#discussion_r603869262
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pyre/default.nix b/pkgs/development/tools/pyre/default.nix
> @@ -0,0 +1,137 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A performant type-checker for Python 3";
> +    homepage = https://pyre-check.org;
> +    license = licenses.mit;
> +    platforms = ocamlPackages.ocaml.meta.platforms;
> +    maintainers = with maintainers; [ teh ];

```suggestion
    maintainers = with maintainers; [ siraben ];
```
