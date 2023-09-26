From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rstudio 2023 09 0 463
Date: Tue, 26 Sep 2023 22:49:12 +0000
Message-ID: <252047.rc1337854581@nixpkgs.nixlore.dev>
In-Reply-To: <252047.rc1337181807@nixpkgs.nixlore.dev>
References: <252047@nixpkgs.nixlore.dev> <252047.rc1337181807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252047#discussion_r1337854581
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
> @@ -40,39 +40,39 @@
> [...]
> -    inherit pname version;
> -    packageJSON = ./package.json;
> -    yarnLock = "${src}/src/gwt/panmirror/src/editor/yarn.lock";
> -    offlineCache = fetchYarnDeps {
> -      inherit yarnLock;
> -      hash = "sha256-v05Up6VMlYlvgUYQVYo+YfpcsMohliNfMgyjq6QymCI=";
> -    };
> +  # rev should be something close to the rstudio release date

In light of that I think choosing closest revision to release is fine.
