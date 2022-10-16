From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.17.2 -> 1.17.3
Date: Sun, 16 Oct 2022 11:27:23 +0000
Message-ID: <196187.rc996429664@nixpkgs.nixlore.dev>
In-Reply-To: <196187.rc996357472@nixpkgs.nixlore.dev>
References: <196187@nixpkgs.nixlore.dev> <196187.rc996357472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196187#discussion_r996429664
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitea/default.nix b/pkgs/applications/version-management/gitea/default.nix
> @@ -14,12 +14,12 @@
> [...]
>  buildGoPackage rec {
>    pname = "gitea";
> -  version = "1.17.2";
> +  version = "1.17.3";
>  
>    # not fetching directly from the git repo, because that lacks several vendor files for the web UI
>    src = fetchurl {
>      url = "https://github.com/go-gitea/gitea/releases/download/v${version}/gitea-src-${version}.tar.gz";

Done
