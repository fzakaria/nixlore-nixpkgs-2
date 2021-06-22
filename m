From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] esphome: 1.19.0 -> 1.19.2; python3Packages.databases: sqlalchemy 1.4.x compat
Date: Tue, 22 Jun 2021 13:00:17 +0000
Message-ID: <127735.rc656196624@nixpkgs.nixlore.dev>
In-Reply-To: <127735.patch.c8db4ba116b8@nixpkgs.nixlore.dev>
References: <127735@nixpkgs.nixlore.dev> <127735.patch.c8db4ba116b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127735#discussion_r656196624
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/esphome/dashboard.nix b/pkgs/tools/misc/esphome/dashboard.nix
> @@ -4,13 +4,15 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "07ammr46bipfi4b7nnjkip5l7966wxqhp5n3g2wqf68m3ymx24s9";
> +    sha256 = "0kwg940pdzjsfbdmcml382khpxm6p1ip0bib0wk8rg8qdvmia7w5";
>    };
>  
> +  doCheck = false;

Please add a comment why tests got disabled. Also we probably want to add a pythonImportsCheck.
