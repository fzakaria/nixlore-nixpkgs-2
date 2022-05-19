From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] nbb: init at 0.5.103
Date: Thu, 19 May 2022 18:00:05 +0000
Message-ID: <173452.rc877372213@nixpkgs.nixlore.dev>
In-Reply-To: <173452.patch.5c1df669ba7e@nixpkgs.nixlore.dev>
References: <173452@nixpkgs.nixlore.dev> <173452.patch.5c1df669ba7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173452#discussion_r877372213
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clojure/nbb/default.nix b/pkgs/development/interpreters/clojure/nbb/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +    export DEPS_CLJ_TOOLS_VERSION=${clojure.version}
> +    mkdir -p .gitlibs
> +    mkdir -p .cpcache
> +    export GITLIBS=.gitlibs
> +    export CLJ_CACHE=.cpcache
> +
> +    mkdir -pv $out/lib/node_modules/nbb
> +    bb release

Are there flags like -j?
