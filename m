From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: remove unused bindings
Date: Thu, 09 Dec 2021 18:37:36 +0000
Message-ID: <149892.rc766056175@nixpkgs.nixlore.dev>
In-Reply-To: <149892.r828059891@nixpkgs.nixlore.dev>
References: <149892@nixpkgs.nixlore.dev> <149892.r828059891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149892#discussion_r766056175
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -66,11 +66,6 @@ let
>    # source tree.
>    extraAttrs = buildFun base;
>  
> -  githubPatch = { commit, sha256, revert ? false }: fetchpatch {

I guess maintainers might want to keep stuff like this if they regularly use it.
