From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update hare and init himitsu
Date: Thu, 23 Jun 2022 01:35:45 +0000
Message-ID: <178594.rc904442657@nixpkgs.nixlore.dev>
In-Reply-To: <178594.patch.f7471ac652d5@nixpkgs.nixlore.dev>
References: <178594@nixpkgs.nixlore.dev> <178594.patch.f7471ac652d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178594#discussion_r904442657
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/hare/harec.nix b/pkgs/development/compilers/hare/harec.nix
> @@ -6,14 +6,14 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "harec";
> -  version = "0.pre+date=2022-04-26";
> +  version = "0.pre+date=2022-06-20";

```suggestion
  version = "unstable-2022-06-20";
```
