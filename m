From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fira-math: init at 0.3.4
Date: Sun, 21 Aug 2022 02:37:03 +0000
Message-ID: <183108.rc950776328@nixpkgs.nixlore.dev>
In-Reply-To: <183108.patch.8b25fb4e4c65@nixpkgs.nixlore.dev>
References: <183108@nixpkgs.nixlore.dev> <183108.patch.8b25fb4e4c65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183108#discussion_r950776328
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/fira-math/default.nix b/pkgs/data/fonts/fira-math/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  user = "firamath";
> +  repo = "firamath";
> +in
> +stdenv.mkDerivation {
> +  inherit pname version;
> +
> +  src = fetchurl {
> +    url = "https://github.com/${user}/${repo}/releases/download/v${version}/FiraMath-Regular.otf";

```suggestion
in
stdenv.mkDerivation {
  inherit pname version;

  src = fetchurl {
    url = "https://github.com/firamath/firamath/releases/download/v${version}/FiraMath-Regular.otf";
```
