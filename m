From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] root: tweak build flags and wrapping flags for auxiliary programs.
Date: Thu, 27 Jan 2022 23:14:00 +0000
Message-ID: <157069.rc794078386@nixpkgs.nixlore.dev>
In-Reply-To: <157069.patch.5a0438f01e0a@nixpkgs.nixlore.dev>
References: <157069@nixpkgs.nixlore.dev> <157069.patch.5a0438f01e0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157069#discussion_r794078386
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
> @@ -120,7 +120,7 @@ stdenv.mkDerivation rec {
>  
>    cmakeFlags = [
>      "-Drpath=ON"
> -    "-DCMAKE_CXX_STANDARD=17"
> +    "-DCMAKE_CXX_STANDARD=11"

I would just remove this setting and let the compiler/build system decide what to use.
```suggestion
```
