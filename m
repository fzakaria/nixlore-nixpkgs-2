From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wallabag: 2.5.1 -> 2.5.2
Date: Wed, 26 Oct 2022 17:54:28 +0000
Message-ID: <197111.rc1006008429@nixpkgs.nixlore.dev>
In-Reply-To: <197111.rc1005967264@nixpkgs.nixlore.dev>
References: <197111@nixpkgs.nixlore.dev> <197111.rc1005967264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197111#discussion_r1006008429
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/wallabag/default.nix b/pkgs/servers/web-apps/wallabag/default.nix
> @@ -15,15 +15,18 @@
> [...]
> +    urls = [
> +      "https://static.wallabag.org/releases/wallabag-release-${version}.tar.gz"
> +      "https://github.com/wallabag/wallabag/releases/download/${version}/wallabag-${version}.tar.gz"
> +    ];
> +    hash = "sha256-Q989SorGPm3KBuQhGAinYU6HGIa9RrhtRPvwGALU6jk=";
>    };
>  
>    patches = [

Feel free to push it.
