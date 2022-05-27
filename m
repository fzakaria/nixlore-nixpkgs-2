From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] go-modules/packages: Run unit tests under subdirs
Date: Fri, 27 May 2022 17:08:36 +0000
Message-ID: <173702.rc883795291@nixpkgs.nixlore.dev>
In-Reply-To: <173702.patch.1b748f081ad7@nixpkgs.nixlore.dev>
References: <173702@nixpkgs.nixlore.dev> <173702.patch.1b748f081ad7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173702#discussion_r883795291
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/skeema/default.nix b/pkgs/tools/system/skeema/default.nix
> @@ -17,6 +17,31 @@ buildGoModule rec {
>  
>    ldflags = [ "-s" "-w" ];
>  
> +  nativeBuildInputs = [ coreutils ];
> +

part of stdenv

```suggestion
```
