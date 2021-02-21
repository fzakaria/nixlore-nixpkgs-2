From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix tzdata cross-compilation
Date: Sun, 21 Feb 2021 07:28:18 +0000
Message-ID: <113819.rc579764556@nixpkgs.nixlore.dev>
In-Reply-To: <113819.patch.acde9a01a3f5@nixpkgs.nixlore.dev>
References: <113819@nixpkgs.nixlore.dev> <113819.patch.acde9a01a3f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113819#discussion_r579764556
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/tzdata/default.nix b/pkgs/data/misc/tzdata/default.nix
> @@ -42,10 +42,11 @@ stdenv.mkDerivation rec {
>  
>    installFlags = [ "ZIC=./zic-native" ];
>  
> +  # NOTE: in cross-compilation scenarios, this is built for the build platform.

```suggestion
```
