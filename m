From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: enable strictDeps in bootstrap packages
Date: Sun, 22 May 2022 13:34:49 +0000
Message-ID: <173909.rc878863191@nixpkgs.nixlore.dev>
In-Reply-To: <173909.patch.6b46fa896e5a@nixpkgs.nixlore.dev>
References: <173909@nixpkgs.nixlore.dev> <173909.patch.6b46fa896e5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173909#discussion_r878863191
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
> @@ -231,6 +231,8 @@ in {
>      enableLTO = false;
>      mimetypesSupport = false;
>    } // sources.python39)).overrideAttrs(old: {
> +    # TODO(@Artturin): Add this to the main cpython expr
> +    strictDeps = true;

Wasn't it there before?
