From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] advi: init at 2.0.0
Date: Mon, 06 Feb 2023 22:19:52 +0000
Message-ID: <214814.rc1097979427@nixpkgs.nixlore.dev>
In-Reply-To: <214814.patch.20e25046ff0b@nixpkgs.nixlore.dev>
References: <214814@nixpkgs.nixlore.dev> <214814.patch.20e25046ff0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214814#discussion_r1097979427
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/advi/default.nix b/pkgs/tools/typesetting/tex/advi/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  # texlive currently does not symlink kpsexpand
> +  kpsexpand = writeShellScriptBin "kpsexpand" ''
> +    exec kpsetool -v
> +  '';
> +in
> +ocamlPackages.buildDunePackage
> +rec {
> +  pname = "advi";

```suggestion
ocamlPackages.buildDunePackage rec {
  pname = "advi";
```
