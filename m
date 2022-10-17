From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.re: 1.9.0 -> 1.10.4
Date: Mon, 17 Oct 2022 09:39:55 +0000
Message-ID: <195928.rc996841065@nixpkgs.nixlore.dev>
In-Reply-To: <195928.patch.65305a821b20@nixpkgs.nixlore.dev>
References: <195928@nixpkgs.nixlore.dev> <195928.patch.65305a821b20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195928#discussion_r996841065
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/re/default.nix b/pkgs/development/ocaml-modules/re/default.nix
> @@ -1,16 +1,29 @@
> [...]
> +
>  buildDunePackage rec {
>    pname = "re";
> -  version = "1.9.0";
> +  version = version_sha.version;
>  
> -  minimumOCamlVersion = "4.02";
> +  minimalOCamlVersion = "4.02";

```suggestion
  minimumOCamlVersion = "4.02";
```
https://github.com/NixOS/nixpkgs/blob/350fd0044447ae8712392c6b212a18bdf2433e71/pkgs/build-support/ocaml/dune.nix#L11 both are supported
