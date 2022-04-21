From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lshw: B.02.18 -> 02.19
Date: Thu, 21 Apr 2022 13:30:59 +0000
Message-ID: <169577.rc855188329@nixpkgs.nixlore.dev>
In-Reply-To: <169577.rc855169472@nixpkgs.nixlore.dev>
References: <169577@nixpkgs.nixlore.dev> <169577.rc855169472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169577#discussion_r855188329
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/lshw/default.nix b/pkgs/tools/system/lshw/default.nix
> @@ -1,40 +1,40 @@
> [...]
>  }:
>  
> +let
> +  # Fix repology.org by not including the prefixed B, otherwise the `pname` attr
> +  # gets filled as `lshw-B.XX.XX` in `nix-env --query --available --attr nixpkgs.lshw --meta`
> +  # See https://github.com/NixOS/nix/pull/4463 for a definitive fix
> +  version = "02.19";
> +  actualVersion = "B.02.19";

Done.
