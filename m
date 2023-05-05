From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitea: 1.19.2 -> 1.19.3
Date: Fri, 05 May 2023 01:32:26 +0000
Message-ID: <229959.rc1185639150@nixpkgs.nixlore.dev>
In-Reply-To: <229959.patch.6645307a41f2@nixpkgs.nixlore.dev>
References: <229959@nixpkgs.nixlore.dev> <229959.patch.6645307a41f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229959#discussion_r1185639150
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitea/default.nix b/pkgs/applications/version-management/gitea/default.nix
> @@ -19,12 +19,12 @@
> [...]
>  buildGoModule rec {
>    pname = "gitea";
> -  version = "1.19.2";
> +  version = "1.19.3";
>  
>    # not fetching directly from the git repo, because that lacks several vendor files for the web UI
>    src = fetchurl {
>      url = "https://dl.gitea.io/gitea/${version}/gitea-src-${version}.tar.gz";

Could you update this to `dl.gitea.com`, there is a redirect in place from .io to .com, but using .com directly would probably be best as we may eventually have to decomm the legacy CDN.
