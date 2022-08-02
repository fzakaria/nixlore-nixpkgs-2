From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinycc: fix for darwin
Date: Tue, 02 Aug 2022 22:44:52 +0000
Message-ID: <181990.rc936084873@nixpkgs.nixlore.dev>
In-Reply-To: <181990.patch.1a4fed1574b3@nixpkgs.nixlore.dev>
References: <181990@nixpkgs.nixlore.dev> <181990.patch.1a4fed1574b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181990#discussion_r936084873
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/tinycc/default.nix b/pkgs/development/compilers/tinycc/default.nix
> @@ -1,50 +1,31 @@
> [...]
>  , texinfo
>  , which
>  }:
>  
>  stdenv.mkDerivation rec {
>    pname = "tcc";
> -  version = "unstable-2022-07-15";
> +  version = "0.9.27+date=2022-05-26";

```suggestion
  version = "0.9.27";
```
The normal version format has no date. We only do that for the unstable one.
