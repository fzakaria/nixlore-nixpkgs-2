From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terranix: use wrapProgram on terranix-doc-json
Date: Tue, 09 Nov 2021 20:28:06 +0000
Message-ID: <145231.rc745998561@nixpkgs.nixlore.dev>
In-Reply-To: <145231.patch.7f407040debf@nixpkgs.nixlore.dev>
References: <145231@nixpkgs.nixlore.dev> <145231.patch.7f407040debf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145231#discussion_r745998561
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terranix/default.nix b/pkgs/applications/networking/cluster/terranix/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, lib, fetchFromGitHub, jq, nix, ... }:
> +{ stdenv, lib, fetchFromGitHub, jq, nix, makeWrapper, ... }:

```suggestion
{ stdenv, lib, fetchFromGitHub, jq, nix, makeWrapper }:
```
