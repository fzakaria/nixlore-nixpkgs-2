From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simpleitk: move headers to dev output
Date: Mon, 25 Apr 2022 09:42:47 +0000
Message-ID: <170165.rc857443930@nixpkgs.nixlore.dev>
In-Reply-To: <170165.patch.fd595b397244@nixpkgs.nixlore.dev>
References: <170165@nixpkgs.nixlore.dev> <170165.patch.fd595b397244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170165#discussion_r857443930
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/simpleitk/default.nix b/pkgs/development/libraries/simpleitk/default.nix
> @@ -4,6 +4,8 @@ stdenv.mkDerivation rec {
>    pname = "simpleitk";
>    version = "2.1.1";
>  
> +  output = [ "out" "dev" ];

```suggestion
  outputs = [ "out" "dev" ];
```
