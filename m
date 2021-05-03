From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cawbird: 1.3.2 -> 1.4.1
Date: Mon, 03 May 2021 15:25:37 +0000
Message-ID: <121426.rc625166076@nixpkgs.nixlore.dev>
In-Reply-To: <121426.patch.0965ceb28682@nixpkgs.nixlore.dev>
References: <121426@nixpkgs.nixlore.dev> <121426.patch.0965ceb28682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121426#discussion_r625166076
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cawbird/default.nix b/pkgs/applications/networking/cawbird/default.nix
> @@ -69,11 +69,13 @@ stdenv.mkDerivation rec {
>      patchShebangs data/meson_post_install.py
>    '';
>  
> +  mesonFlags = [ "-Dconsumer_key_base64=VmY5dG9yRFcyWk93MzJEZmhVdEk5Y3NMOA==" "-Dconsumer_secret_base64=MThCRXIxbWRESDQ2Y0podzVtVU13SGUyVGlCRXhPb3BFRHhGYlB6ZkpybG5GdXZaSjI=" ];

```suggestion
  mesonFlags = [
    "-Dconsumer_key_base64=VmY5dG9yRFcyWk93MzJEZmhVdEk5Y3NMOA=="
    "-Dconsumer_secret_base64=MThCRXIxbWRESDQ2Y0podzVtVU13SGUyVGlCRXhPb3BFRHhGYlB6ZkpybG5GdXZaSjI="
  ];
```
