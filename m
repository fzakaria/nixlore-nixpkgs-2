From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] prefetch-yarn-deps, fetchYarnDeps: init
Date: Wed, 13 Oct 2021 10:27:38 +0000
Message-ID: <140701.rc727921164@nixpkgs.nixlore.dev>
In-Reply-To: <140701.rc727862297@nixpkgs.nixlore.dev>
References: <140701@nixpkgs.nixlore.dev> <140701.rc727862297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140701#discussion_r727921164
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
> @@ -13,27 +14,28 @@
> 
>  , useWayland ? false
>  }:
> -# Notes for maintainers:
> -# * versions of `element-web` and `element-desktop` should be kept in sync.
> -# * the Yarn dependency expression must be updated with `./update-element-desktop.sh <git release tag>`

Yup, the update script handles both element-web and element-desktop, so they are always in sync.
