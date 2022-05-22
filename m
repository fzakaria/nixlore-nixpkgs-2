From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: enable strictDeps in bootstrap packages
Date: Sun, 22 May 2022 13:43:23 +0000
Message-ID: <173909.rc878864257@nixpkgs.nixlore.dev>
In-Reply-To: <173909.rc878863113@nixpkgs.nixlore.dev>
References: <173909@nixpkgs.nixlore.dev> <173909.rc878863113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173909#discussion_r878864257
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -104,8 +104,6 @@ let
>  
>    version = with sourceVersion; "${major}.${minor}.${patch}${suffix}";
>  
> -  strictDeps = true;
> -

see my comment in https://github.com/NixOS/nixpkgs/commit/73dee3ad
