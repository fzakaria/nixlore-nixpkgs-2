From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: rename name to pname&version
Date: Mon, 07 Mar 2022 16:46:47 +0000
Message-ID: <163131.rc820896691@nixpkgs.nixlore.dev>
In-Reply-To: <163131.patch.783d2679e5bb@nixpkgs.nixlore.dev>
References: <163131@nixpkgs.nixlore.dev> <163131.patch.783d2679e5bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163131#discussion_r820896691
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/racket/minimal.nix b/pkgs/development/interpreters/racket/minimal.nix
> @@ -2,9 +2,9 @@
>  }:
>  
>  racket.overrideAttrs (oldAttrs: rec {
> -  name = "racket-minimal-${oldAttrs.version}";
> +  pname = "racket-minimal";
> +  version = oldAttrs.version;
>    src = oldAttrs.src.override {
> -    inherit name;

Not sure if we want to inherit pname + version here.
