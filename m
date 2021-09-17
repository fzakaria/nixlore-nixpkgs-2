From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clojure-lsp: Add updateScript + bump
Date: Fri, 17 Sep 2021 15:33:24 +0000
Message-ID: <137832.rc711157779@nixpkgs.nixlore.dev>
In-Reply-To: <137832.patch.ff7905256c42@nixpkgs.nixlore.dev>
References: <137832@nixpkgs.nixlore.dev> <137832.patch.ff7905256c42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137832#discussion_r711157779
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/clojure-lsp/default.nix b/pkgs/development/tools/misc/clojure-lsp/default.nix
> @@ -49,6 +50,27 @@ stdenv.mkDerivation rec {
>      runHook postCheck
>    '';
>  
> +  passthru.updateScript = writeScript "update-clojure-lsp" ''
> +    #!/usr/bin/env nix-shell
> +    #!nix-shell -i bash -p curl common-updater-scripts

Missing jq, gnused and nix.
