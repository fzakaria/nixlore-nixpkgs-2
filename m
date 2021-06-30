From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weidu: init at 247
Date: Wed, 30 Jun 2021 22:27:42 +0000
Message-ID: <128722.rc661851020@nixpkgs.nixlore.dev>
In-Reply-To: <128722.patch.7046ee9476e2@nixpkgs.nixlore.dev>
References: <128722@nixpkgs.nixlore.dev> <128722.patch.7046ee9476e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128722#discussion_r661851020
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/elkhound/default.nix b/pkgs/development/tools/elkhound/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    done
> +    install -Dm444 -t $out/share/doc/${pname} $src/src/elkhound/*.txt
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A parser generator which emits GLR parsers, either in OCaml or C++.";

```suggestion
    description = "A parser generator which emits GLR parsers, either in OCaml or C++";
```
