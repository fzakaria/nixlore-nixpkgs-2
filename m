From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exa: remove as unmaintained upstream
Date: Wed, 13 Sep 2023 01:10:24 +0000
Message-ID: <253683.rc1323808593@nixpkgs.nixlore.dev>
In-Reply-To: <253683.patch.8b1f2609ea7c@nixpkgs.nixlore.dev>
References: <253683@nixpkgs.nixlore.dev> <253683.patch.8b1f2609ea7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253683#discussion_r1323808593
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -496,6 +496,7 @@ mapAliases ({
>    euca2tools = throw "euca2ools has been removed because it is unmaintained upstream and still uses python2"; # Added 2022-01-01
>    evilvte = throw "evilvte has been removed from nixpkgs for being unmaintained with security issues and dependant on an old version of vte which was removed"; # Added 2022-01-14
>    evolution_data_server = throw "'evolution_data_server' has been renamed to/replaced by 'evolution-data-server'"; # Converted to throw 2022-02-22
> +  exa = throw "'exa' has been removed because it is unmaintained upstream. Consider using 'eza', a maintained fork"; # Added 2023-09-07

Why not
```suggestion
  exa = eza; # Added 2023-09-07
```
?
