From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlang: 0.1.21 -> weekly.2021.25
Date: Sat, 26 Jun 2021 16:52:35 +0000
Message-ID: <128197.rc659191923@nixpkgs.nixlore.dev>
In-Reply-To: <128197.patch.e73b32f1c51d@nixpkgs.nixlore.dev>
References: <128197@nixpkgs.nixlore.dev> <128197.patch.e73b32f1c51d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128197#discussion_r659191923
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/vlang/default.nix b/pkgs/development/compilers/vlang/default.nix
> @@ -4,32 +4,33 @@ assert stdenv.hostPlatform.isUnix -> upx != null;
>  
>  stdenv.mkDerivation rec {
>    pname = "vlang";
> -  version = "0.1.21";
> +  version = "unstable-2021-06-21";

```suggestion
  version = "weekly.2021.25";
```
