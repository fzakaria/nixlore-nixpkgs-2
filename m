From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Thu, 06 Oct 2022 12:37:34 +0000
Message-ID: <189539.rc988995340@nixpkgs.nixlore.dev>
In-Reply-To: <189539.rc988741364@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.rc988741364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r988995340
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -275,6 +275,51 @@ mkYarnPackage rec {
>    - The `echo 9` steps comes from this answer: <https://stackoverflow.com/a/49139496>
>    - Exporting the headers in `npm_config_nodedir` comes from this issue: <https://github.com/nodejs/node-gyp/issues/1191#issuecomment-301243919>
> 
> +### buildNpmPackage {#javascript-buildNpmPackage}
> +
> +`buildNpmPackage` allows you to package npm-based projects in Nixpkgs without the use of an auto-generated dependencies file ([node2nix](#javascript-node2nix)):
> +
> +```nix

`NODE_OPTIONS` primarily. What stirred me up were the `mkDerivation` default ones, but maybe I'm overreacting and we just have to assume people know what this is about.
