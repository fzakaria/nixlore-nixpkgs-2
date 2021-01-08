From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.32.0 -> 1.32.1
Date: Fri, 08 Jan 2021 08:20:43 +0000
Message-ID: <108708.rc553801582@nixpkgs.nixlore.dev>
In-Reply-To: <108708.patch.ac24eaff9e93@nixpkgs.nixlore.dev>
References: <108708@nixpkgs.nixlore.dev> <108708.patch.ac24eaff9e93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108708#discussion_r553801582
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/busybox/default.nix b/pkgs/os-specific/linux/busybox/default.nix
> @@ -48,14 +48,14 @@ let
>  in
>  
>  stdenv.mkDerivation rec {
> -  name = "busybox-1.32.0";
> +  name = "busybox-1.32.1";

```suggestion
  pname = "busybox";
  version = "1.32.1";
```
