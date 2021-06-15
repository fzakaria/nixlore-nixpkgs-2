From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] applications/development: /s/name/pname&version/
Date: Tue, 15 Jun 2021 01:16:17 +0000
Message-ID: <126894.rc651377872@nixpkgs.nixlore.dev>
In-Reply-To: <126894.patch.6f04cd0e6967@nixpkgs.nixlore.dev>
References: <126894@nixpkgs.nixlore.dev> <126894.patch.6f04cd0e6967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126894#discussion_r651377872
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/drush/default.nix b/pkgs/development/tools/misc/drush/default.nix
> @@ -11,8 +12,10 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> -  src = fetchurl {
> -    url    = "https://github.com/drush-ops/drush/archive/6.1.0.tar.gz";
> +  src = fetchFromGitHub {
> +    owner = "drush-ops";
> +    repo  = "${pname}";
> +    rev = "${version}";

```suggestion
    repo  = pname;
    rev = version;
```
