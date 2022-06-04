From: "RasmusRendal" <RasmusRendal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symbolic-preview: 0.0.2 -> 0.0.3
Date: Sat, 04 Jun 2022 15:59:51 +0000
Message-ID: <176259.rc889580403@nixpkgs.nixlore.dev>
In-Reply-To: <176259.patch.9fc54a1723ba@nixpkgs.nixlore.dev>
References: <176259@nixpkgs.nixlore.dev> <176259.patch.9fc54a1723ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176259#discussion_r889580403
X-GitHub-Login: RasmusRendal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/symbolic-preview/default.nix b/pkgs/applications/graphics/symbolic-preview/default.nix
> @@ -1,25 +1,21 @@
> [...]
> -  version = "0.0.2";
> +  version = "0.0.3";
>  
>    src = fetchurl {
> -    url = "https://gitlab.gnome.org/World/design/symbolic-preview/uploads/91fd27bb70553c8d6c3ad2a35446ff6e/symbolic-preview-${version}.tar.xz";
> -    sha256 = "1v8l10ppwbjkrq7nvb0wqc3pid6pd8dqpki3jhmjjkmbd7rpdpkq";
> +    url = "https://gitlab.gnome.org/World/design/symbolic-preview/uploads/df71a2eee9ea0c90b3d146e7286fec42/symbolic-preview-${version}.tar.xz";
> +    sha256 = "08g2sbdb1x5z26mi68nmciq6xwv0chvxw6anj1qdfh7npsg0dm4c";

```suggestion
    url = "https://gitlab.gnome.org/World/design/symbolic-preview/-/archive/${version}/symbolic-preview-${version}.tar.gz";
    sha256 = "0h8h0rnnpwv355icj4qfh6mzvvaiqm9dmdrci5q2mwg5fccvjh0m";
```

Seems they publish releases, we can use those instead :)
