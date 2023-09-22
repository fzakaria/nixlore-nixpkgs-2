From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.camomile: add v2.0.0
Date: Fri, 22 Sep 2023 23:30:41 +0000
Message-ID: <242103.rc1334880868@nixpkgs.nixlore.dev>
In-Reply-To: <242103.rc1334847629@nixpkgs.nixlore.dev>
References: <242103@nixpkgs.nixlore.dev> <242103.rc1334847629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242103#discussion_r1334880868
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/soupault/default.nix b/pkgs/tools/typesetting/soupault/default.nix
> @@ -1,6 +1,7 @@
>  { lib
> +, stdenv
>  , fetchFromGitea
> -, fetchpatch
> +, darwin

Those I saw, but they are in the file `pkgs/development/ocaml-modules/camomile/default.nix`. My question is about the file `pkgs/tools/typesetting/soupault/default.nix` where these two lines are added but don't seem to be used anywhere.
