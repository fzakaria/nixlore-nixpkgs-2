From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace '-git' packages with 'unstable-' in version
Date: Wed, 10 Nov 2021 19:05:54 +0000
Message-ID: <145396.rc746904818@nixpkgs.nixlore.dev>
In-Reply-To: <145396.patch.4a75b55dc21f@nixpkgs.nixlore.dev>
References: <145396@nixpkgs.nixlore.dev> <145396.patch.4a75b55dc21f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145396#discussion_r746904818
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/lwt/camlp4.nix b/pkgs/development/ocaml-modules/lwt/camlp4.nix
> @@ -2,7 +2,7 @@
>  
>  buildDunePackage rec {
>    pname = "lwt_camlp4";
> -  version = "git-20180325";
> +  version = "unstable-20180325";

```suggestion
  version = "unstable-2018-03-25";
```
