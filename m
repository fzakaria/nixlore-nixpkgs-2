From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-policy-agent: 0.32.1 -> 0.33.1
Date: Thu, 07 Oct 2021 19:54:28 +0000
Message-ID: <140769.rc724487513@nixpkgs.nixlore.dev>
In-Reply-To: <140769.rc724463712@nixpkgs.nixlore.dev>
References: <140769@nixpkgs.nixlore.dev> <140769.rc724463712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140769#discussion_r724487513
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/open-policy-agent/default.nix b/pkgs/development/tools/open-policy-agent/default.nix
> @@ -1,26 +1,55 @@
> [...]
> +, buildGoModule
> +, fetchFromGitHub
> +
> +# Below you can add go tags.
> +# You can enable wasm evaluation by adding "opa_wasm" at the cost of
> +# reproducability and slightly longer build and testing.
> +# If you only use open-policy-agent wasm compiling you don't need this.
> +, tags ? [ ]

Could do. Only other thing is there's a slow tag for extra tests but I guess thats not too useful
