From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wallabag: 2.5.1 -> 2.5.2
Date: Wed, 26 Oct 2022 17:15:33 +0000
Message-ID: <197111.rc1005967264@nixpkgs.nixlore.dev>
In-Reply-To: <197111.patch.f3d6070f25c3@nixpkgs.nixlore.dev>
References: <197111@nixpkgs.nixlore.dev> <197111.patch.f3d6070f25c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197111#discussion_r1005967264
X-GitHub-Login: jtojnar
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

Might be useful to pick https://github.com/jtojnar/nixfiles/blob/eaf8a54818f4b90a2d48f9fbd6f7aef97f08fdd0/hosts/azazel/ogion.cz/bag/default.nix#L9-L15 to fix sending e-mails.
