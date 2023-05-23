From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 4.12.0 -> 4.13.0
Date: Tue, 23 May 2023 08:02:51 +0000
Message-ID: <233493.rc1201734885@nixpkgs.nixlore.dev>
In-Reply-To: <233493.rc1201682343@nixpkgs.nixlore.dev>
References: <233493@nixpkgs.nixlore.dev> <233493.rc1201682343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233493#discussion_r1201734885
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/code-server/default.nix b/pkgs/servers/code-server/default.nix
> @@ -1,12 +1,12 @@
>  { lib, stdenv, fetchFromGitHub, buildGoModule, makeWrapper
>  , cacert, moreutils, jq, git, rsync, pkg-config, yarn, python3
> -, esbuild, nodejs_16, node-gyp, libsecret, xorg, ripgrep
> +, esbuild, nodejs_18, node-gyp, libsecret, xorg, ripgrep

`nodejs_16` has been deprecated, so I'm just checking if this is working with NodeJS 18. I already made the change in openvscode-server at https://github.com/NixOS/nixpkgs/pull/232887
