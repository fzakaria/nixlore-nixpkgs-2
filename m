From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wallabag: 2.5.2 -> 2.5.3
Date: Sun, 05 Feb 2023 16:10:22 +0000
Message-ID: <213966.rc1096732366@nixpkgs.nixlore.dev>
In-Reply-To: <213966.patch.98c6798b1024@nixpkgs.nixlore.dev>
References: <213966@nixpkgs.nixlore.dev> <213966.patch.98c6798b1024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213966#discussion_r1096732366
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/wallabag/default.nix b/pkgs/servers/web-apps/wallabag/default.nix
> @@ -27,7 +27,7 @@ stdenv.mkDerivation {
>        "https://static.wallabag.org/releases/wallabag-release-${version}.tar.gz"
>        "https://github.com/wallabag/wallabag/releases/download/${version}/wallabag-${version}.tar.gz"
>      ];
> -    hash = "sha256-Q989SorGPm3KBuQhGAinYU6HGIa9RrhtRPvwGALU6jk=";
> +    hash = "sha256-a30z9rdXcfc2eVuShEobgDWWHr9TfMwq9WwaWdrI3QU=";

Looks like the hash changed to `sha256-3o5LFGPd4oFz3leKzCy7lIjQ3ELSLqZuIswptB7i24U=`: https://github.com/NixOS/nixpkgs/pull/214775
