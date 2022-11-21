From: "panda2134" <panda2134@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] netlify-cli: 6.13.2 -> 12.2.4, esbuild_netlify: 0.13.6 -> 0.14.39
Date: Mon, 21 Nov 2022 16:57:20 +0000
Message-ID: <201937.rc1028304613@nixpkgs.nixlore.dev>
In-Reply-To: <201937.rc1027365446@nixpkgs.nixlore.dev>
References: <201937@nixpkgs.nixlore.dev> <201937.rc1027365446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201937#discussion_r1028304613
X-GitHub-Login: panda2134
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/esbuild/netlify.nix b/pkgs/development/tools/esbuild/netlify.nix
> @@ -7,28 +7,16 @@
>  
>  buildGoModule rec {
>    pname = "esbuild";
> -  version = "0.13.6";
> +  version = "0.14.39";

That's because netlify-cli requires a fork of the original esbuild with new features. The link you provided is the original esbuild codebase. That's why I fetched netlify/esbuild instead, whose newest version is 0.14.39.
