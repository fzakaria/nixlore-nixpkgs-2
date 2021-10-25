From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Various strictDeps and cross fixes
Date: Mon, 25 Oct 2021 08:39:17 +0000
Message-ID: <142602.rc735379175@nixpkgs.nixlore.dev>
In-Reply-To: <142602.patch.66ee13595f76@nixpkgs.nixlore.dev>
References: <142602@nixpkgs.nixlore.dev> <142602.patch.66ee13595f76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142602#discussion_r735379175
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/autogen/default.nix b/pkgs/development/tools/misc/autogen/default.nix
> @@ -64,8 +66,6 @@ stdenv.mkDerivation rec {
>        "--enable-timeout=78"
>      ]
>      ++ (lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [

```suggestion
    ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
```
