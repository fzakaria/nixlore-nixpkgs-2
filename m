From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fig2dev: 3.2.7b -> 3.2.8
Date: Tue, 19 Jan 2021 22:43:46 +0000
Message-ID: <110022.rc560549112@nixpkgs.nixlore.dev>
In-Reply-To: <110022.patch.6974aa771208@nixpkgs.nixlore.dev>
References: <110022@nixpkgs.nixlore.dev> <110022.patch.6974aa771208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110022#discussion_r560549112
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/fig2dev/default.nix b/pkgs/applications/graphics/fig2dev/default.nix
> @@ -1,26 +1,33 @@
> [...]
>  
>  let
> -  version = "3.2.7b";
> -
> +  version = "3.2.8";
>  in stdenv.mkDerivation {
>    pname = "fig2dev";
>    inherit version;

```suggestion
in stdenv.mkDerivation rc {
  pname = "fig2dev";
  version = "3.2.8";
```

that let in is totally not required.
