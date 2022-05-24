From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monado: 21.0.0 -> unstable-2022-05-28
Date: Tue, 24 May 2022 17:35:23 +0000
Message-ID: <173907.rc880784133@nixpkgs.nixlore.dev>
In-Reply-To: <173907.patch.e428b1bca3b4@nixpkgs.nixlore.dev>
References: <173907@nixpkgs.nixlore.dev> <173907.patch.e428b1bca3b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173907#discussion_r880784133
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/monado/default.nix b/pkgs/applications/graphics/monado/default.nix
> @@ -46,25 +45,16 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "monado";
> -  version = "21.0.0";
> +  version = "21.0.0+date=2022-05-21";

```suggestion
  version = "unstable-2022-05-21";
```
