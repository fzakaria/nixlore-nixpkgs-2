From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unityhub: 2.3.2 -> 3.4.1
Date: Mon, 13 Mar 2023 22:02:29 +0000
Message-ID: <204005.rc1134660581@nixpkgs.nixlore.dev>
In-Reply-To: <204005.patch.e4959cfe9788@nixpkgs.nixlore.dev>
References: <204005@nixpkgs.nixlore.dev> <204005.patch.e4959cfe9788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204005#discussion_r1134660581
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/unityhub/default.nix b/pkgs/development/tools/unityhub/default.nix
> @@ -1,45 +1,129 @@
> [...]
> +, extraLibs ? pkgs: [ ]
> +}:
>  
> -appimageTools.wrapType2 rec {
> -  pname = "unityhub";
> -  version = "2.3.2";
> +stdenv.mkDerivation rec {
> +  name = "unityhub";

```suggestion
  pname = "unityhub";
```
