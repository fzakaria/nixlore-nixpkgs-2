From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Thu, 06 Oct 2022 11:41:20 +0000
Message-ID: <189539.rc988926850@nixpkgs.nixlore.dev>
In-Reply-To: <189539.rc988739207@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.rc988739207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r988926850
X-GitHub-Login: winterqt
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

> Formulate this constructively and in a self-contained manner. What you currently say is essentially "this is something else than `node2nix`". To make sense of such a statement one would have to know what `node2nix` is and how it works, and we cannot expect anyone to do that in a manual that probably no person has ever read in its entirety.

So it should be clearer than just "this doesn't use an auto-generated dependency file"? Should I give reasons that this would be preferred over doing that?

> This introduction needs at least a note on how this works in principle, and that it takes a superset the parameters used for `stdenv.mkDerivation` (and link to that). Otherwise your listing of parameters will be incomplete. We have the [exact same problem in the Nix manual](https://github.com/NixOS/nix/issues/6817#issuecomment-1269431748), and it's really confusing to readers.

Agreed, will fix.
