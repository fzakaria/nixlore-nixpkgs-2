From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python minor package set update
Date: Sun, 10 Oct 2021 23:19:00 +0000
Message-ID: <141037.rc725715341@nixpkgs.nixlore.dev>
In-Reply-To: <141037.rc725671313@nixpkgs.nixlore.dev>
References: <141037@nixpkgs.nixlore.dev> <141037.rc725671313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141037#discussion_r725715341
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/frozendict/default.nix b/pkgs/development/python-modules/frozendict/default.nix
> @@ -9,14 +9,14 @@
>  
>  buildPythonPackage rec {
>    pname = "frozendict";
> -  version = "2.0.5";  # 2.0.6 breaks canonicaljson
> +  version = "2.0.6";  # 2.0.6 breaks canonicaljson

Frozendict is pinned in matrix-synapse, where the issue came up.
