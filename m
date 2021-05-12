From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdcm: 3.0.8 -> 3.0.9
Date: Wed, 12 May 2021 16:09:52 +0000
Message-ID: <122654.rc631191810@nixpkgs.nixlore.dev>
In-Reply-To: <122654.patch.e11b3b8b9030@nixpkgs.nixlore.dev>
References: <122654@nixpkgs.nixlore.dev> <122654.patch.e11b3b8b9030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122654#discussion_r631191810
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdcm/default.nix b/pkgs/development/libraries/gdcm/default.nix
> @@ -1,40 +1,48 @@
> [...]
> -    cd ../build
> -  '';
> -
>    nativeBuildInputs = [ cmake ];
> -  buildInputs = [ vtk_7 ]
> +
> +  buildInputs = [ ]
> +    ++ lib.optional enableVTK [

```suggestion
  buildInputs = lib.optional enableVTK [
```
