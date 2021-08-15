From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hotspot: add rust demangling support (merge with next hotspot release)
Date: Sun, 15 Aug 2021 00:42:34 +0000
Message-ID: <133655.rc689009785@nixpkgs.nixlore.dev>
In-Reply-To: <133655.patch.cd9582b57588@nixpkgs.nixlore.dev>
References: <133655@nixpkgs.nixlore.dev> <133655.patch.cd9582b57588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133655#discussion_r689009785
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/hotspot/default.nix b/pkgs/development/tools/analysis/hotspot/default.nix
> @@ -1,36 +1,42 @@
> [...]
> +, kddockwidgets
> +, rustc-demangle
>  }:
>  
>  mkDerivation rec {
>    pname = "hotspot";
> -  version = "1.3.0";
> +  version = "2021-08-13";

```suggestion
  version = "unstable-2021-08-13";
```
