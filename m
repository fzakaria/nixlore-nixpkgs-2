From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace '-git' packages with 'unstable-' in version
Date: Wed, 10 Nov 2021 19:06:40 +0000
Message-ID: <145396.rc746905646@nixpkgs.nixlore.dev>
In-Reply-To: <145396.patch.4a75b55dc21f@nixpkgs.nixlore.dev>
References: <145396@nixpkgs.nixlore.dev> <145396.patch.4a75b55dc21f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145396#discussion_r746905646
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/vobsub2srt/default.nix b/pkgs/tools/cd-dvd/vobsub2srt/default.nix
> @@ -1,8 +1,8 @@
>  { lib, stdenv, fetchgit, cmake, libtiff, pkg-config, tesseract }:
>  
>  stdenv.mkDerivation rec {
> -  pname = "vobsub2srt-git";
> -  version = "20140817-${builtins.substring 0 7 rev}";
> +  pname = "vobsub2srt";
> +  version = "unstable-2014-08-17-${builtins.substring 0 7 rev}";

```suggestion
  version = "unstable-2014-08-17";
```
