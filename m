From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comby: init at 1.5.1
Date: Sat, 22 May 2021 11:16:15 +0000
Message-ID: <123986.rc637390713@nixpkgs.nixlore.dev>
In-Reply-To: <123986.patch.6decbaa747c1@nixpkgs.nixlore.dev>
References: <123986@nixpkgs.nixlore.dev> <123986.patch.6decbaa747c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123986#discussion_r637390713
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/comby/default.nix b/pkgs/development/tools/comby/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +        ocamlPackages.mparser-pcre
> +        ocamlPackages.ocaml_pcre
> +      ];
> +
> +      meta = {
> +        description = "Tool for searching changing code structure";
> +        license = lib.licenses.asl20;
> +        homepage = "https://comby.dev/";

```suggestion
        homepage = "https://comby.dev";
```
