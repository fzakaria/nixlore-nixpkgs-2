From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cling, time-ghc-modules: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 22:17:42 +0000
Message-ID: <602071.rc4906537950@nixpkgs.nixlore.dev>
In-Reply-To: <602071.patch.0c414af61e50@nixpkgs.nixlore.dev>
References: <602071@nixpkgs.nixlore.dev> <602071.patch.0c414af61e50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602071#discussion_r4906537950
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/time-ghc-modules/package.nix b/pkgs/by-name/ti/time-ghc-modules/package.nix
> @@ -2,6 +2,7 @@
>    lib,
>    stdenv,
>    fetchFromGitHub,
> +  bashNonInteractive,

Nit: maybe alphabetize this list? Otherwise LGTM, thanks!
