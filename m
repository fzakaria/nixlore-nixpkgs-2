From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ezquake: 3.2.3 -> 3.6.2
Date: Thu, 06 Jul 2023 20:44:53 +0000
Message-ID: <226174.rc1254900194@nixpkgs.nixlore.dev>
In-Reply-To: <226174.patch.05207f4addb5@nixpkgs.nixlore.dev>
References: <226174@nixpkgs.nixlore.dev> <226174.patch.05207f4addb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226174#discussion_r1254900194
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ezquake/default.nix b/pkgs/games/ezquake/default.nix
> @@ -1,21 +1,23 @@
> [...]
>    src = fetchFromGitHub {
> -    owner = "ezQuake";
> +    owner = "QW-Group";
>      repo = pname + "-source";
>      rev = version;
> -    sha256 = "sha256-EBhKmoX11JavTG6tPfg15FY2lqOFfzSDg3058OWfcYQ=";
> +    sha256 = "sha256-mi/VDSZ+ybEAaZOhBGh/cSnrRUAB/h+WQZ4Aml0UfW4=";
> +    fetchSubmodules = true;

```suggestion
    fetchSubmodules = true;
    hash = "sha256-mi/VDSZ+ybEAaZOhBGh/cSnrRUAB/h+WQZ4Aml0UfW4=";
```
