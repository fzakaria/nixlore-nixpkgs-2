From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beam-modules: add fetch-mix-deps
Date: Thu, 31 Dec 2020 03:16:54 +0000
Message-ID: <107440.rc550385301@nixpkgs.nixlore.dev>
In-Reply-To: <107440.rc550344071@nixpkgs.nixlore.dev>
References: <107440@nixpkgs.nixlore.dev> <107440.rc550344071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107440#discussion_r550385301
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/fetch-mix-deps.nix b/pkgs/development/beam-modules/fetch-mix-deps.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  outputHashAlgo = "sha256";
> +  outputHashMode = "recursive";
> +  outputHash = sha256;
> +
> +  impureEnvVars = stdenvNoCC.lib.fetchers.proxyImpureEnvVars;
> +  inherit meta;
> +})

Interested to hear other people's opinion. On my end I can't see use case for making it more hackable. Interesting idea though.
