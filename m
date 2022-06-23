From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update hare and init himitsu
Date: Thu, 23 Jun 2022 01:35:26 +0000
Message-ID: <178594.rc904442560@nixpkgs.nixlore.dev>
In-Reply-To: <178594.patch.8ecf252eda03@nixpkgs.nixlore.dev>
References: <178594@nixpkgs.nixlore.dev> <178594.patch.8ecf252eda03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178594#discussion_r904442560
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/hare/hare.nix b/pkgs/development/compilers/hare/hare.nix
> @@ -11,16 +11,18 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "hare";
> -  version = "0.pre+date=2022-04-27";
> +  version = "0.pre+date=2022-06-18";

Reverting my old decisions...

```suggestion
  version = "unstable-2022-06-18";
```
