From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] haxe: 3.4.6 -> 4.2.1
Date: Sun, 14 Mar 2021 16:48:48 +0000
Message-ID: <116302.rc593928863@nixpkgs.nixlore.dev>
In-Reply-To: <116302.patch.e26a38901798@nixpkgs.nixlore.dev>
References: <116302@nixpkgs.nixlore.dev> <116302.patch.e26a38901798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116302#discussion_r593928863
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/luv/default.nix b/pkgs/development/ocaml-modules/luv/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/aantron/luv/releases/download/0.5.6/luv-0.5.6.tar.gz";
> +    sha256 = "119nv250fsadvrs94nwzk7qvlwr0kvcpkbwcmfkh13byg8nhkn1m";
> +  };
> +
> +  propagatedBuildInputs = [ ctypes ];
> +
> +  meta = {

```suggestion
  meta = with lib; {
```
