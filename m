From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] development: /s/name/pname&version/
Date: Wed, 16 Jun 2021 16:01:30 +0000
Message-ID: <127003.rc652833318@nixpkgs.nixlore.dev>
In-Reply-To: <127003.patch.58a2d4b666be@nixpkgs.nixlore.dev>
References: <127003@nixpkgs.nixlore.dev> <127003.patch.58a2d4b666be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127003#discussion_r652833318
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cloog-ppl/default.nix b/pkgs/development/libraries/cloog-ppl/default.nix
> @@ -1,10 +1,11 @@
>  { fetchurl, lib, stdenv, ppl, autoreconfHook }:
>  
>  stdenv.mkDerivation rec {
> -  name = "cloog-ppl-0.15.11";
> +  pname = "cloog-ppl-0.15.11";
> +  version = "cloog-ppl-0.15.11";

```suggestion
  pname = "cloog-ppl";
  version = "0.15.11";
```
