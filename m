From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terra: 1.0.5 -> 1.0.6
Date: Wed, 07 Sep 2022 23:56:23 +0000
Message-ID: <190061.rc965390039@nixpkgs.nixlore.dev>
In-Reply-To: <190061.patch.3944702571d3@nixpkgs.nixlore.dev>
References: <190061@nixpkgs.nixlore.dev> <190061.patch.3944702571d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190061#discussion_r965390039
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/terra/default.nix b/pkgs/development/compilers/terra/default.nix
> @@ -86,7 +86,7 @@ in stdenv.mkDerivation rec {
>    meta = with lib; {
>      description = "A low-level counterpart to Lua";
>      homepage = "https://terralang.org/";
> -    platforms = platforms.x86_64 ++ platforms.linux;
> +    platforms = platforms.x86_64 ++ platforms.aarch64;

```suggestion
    platforms = platforms.all;
```
besides that, LGTM
