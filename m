From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wallabag: 2.5.1 -> 2.5.2
Date: Wed, 26 Oct 2022 14:53:22 +0000
Message-ID: <197111.rc1005796260@nixpkgs.nixlore.dev>
In-Reply-To: <197111.patch.f3d6070f25c3@nixpkgs.nixlore.dev>
References: <197111@nixpkgs.nixlore.dev> <197111.patch.f3d6070f25c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197111#discussion_r1005796260
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/wallabag/default.nix b/pkgs/servers/web-apps/wallabag/default.nix
> @@ -15,15 +15,15 @@
> [...]
>    inherit pname version;
>  
> -  # GitHub distribution does not include vendored files
> +  # Release tarball includes vendored files
>    src = fetchurl {
> -    url = "https://static.wallabag.org/releases/wallabag-release-${version}.tar.gz";
> -    hash = "sha256-vurjWI5Sh/SFPtxd5cHaaw7edcAzNub/duhOUF+Wshk=";
> +    url = "https://github.com/wallabag/wallabag/releases/download/${version}/wallabag-${version}.tar.gz";

Why not continue using the static page?
