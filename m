From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pcm: 202107 -> 202110
Date: Tue, 02 Nov 2021 09:59:47 +0000
Message-ID: <144175.rc740896405@nixpkgs.nixlore.dev>
In-Reply-To: <144175.patch.0688e6893e43@nixpkgs.nixlore.dev>
References: <144175@nixpkgs.nixlore.dev> <144175.patch.0688e6893e43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144175#discussion_r740896405
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pcm/default.nix b/pkgs/os-specific/linux/pcm/default.nix
> @@ -1,16 +1,18 @@
>  { lib, stdenv, fetchFromGitHub }:
>  
>  stdenv.mkDerivation rec {
> -  version = "202107";
> +  version = "202110";
>    pname = "pcm";

```suggestion
  pname = "pcm";
  version = "202110";
```
