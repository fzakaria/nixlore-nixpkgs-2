From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: 1.20.4 -> 2021.8.0
Date: Thu, 19 Aug 2021 18:26:41 +0000
Message-ID: <134647.rc692381502@nixpkgs.nixlore.dev>
In-Reply-To: <134647.patch.e46317b5f2bc@nixpkgs.nixlore.dev>
References: <134647@nixpkgs.nixlore.dev> <134647.patch.e46317b5f2bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134647#discussion_r692381502
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/esphome/default.nix b/pkgs/tools/misc/esphome/default.nix
> @@ -16,13 +16,13 @@ let
> [...]
> +  version = "2021.8.0";
>  
>    src = fetchFromGitHub {
>      owner = pname;
>      repo = pname;
> -    rev = "v${version}";
> -    sha256 = "sha256-Z2/7J8F9o+ZY+7Q9bpAT79yHqUFyJu9usu4XI4PhpCI=";
> +    rev = "${version}";

```suggestion
    rev = version;
```
