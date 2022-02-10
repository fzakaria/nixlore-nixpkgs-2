From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: rename name to pname&version
Date: Thu, 10 Feb 2022 00:06:12 +0000
Message-ID: <158454.rc803193041@nixpkgs.nixlore.dev>
In-Reply-To: <158454.patch.ca1638cbff99@nixpkgs.nixlore.dev>
References: <158454@nixpkgs.nixlore.dev> <158454.patch.ca1638cbff99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158454#discussion_r803193041
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/batteries/default.nix b/pkgs/development/ocaml-modules/batteries/default.nix
> @@ -6,10 +6,10 @@ if !lib.versionAtLeast ocaml.version "4.02"
>  then throw "batteries is not available for OCaml ${ocaml.version}"
>  else
>  
> -let version = "3.4.0"; in

```suggestion
```
