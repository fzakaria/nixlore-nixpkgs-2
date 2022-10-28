From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcwd: 2019-05-09 -> 1.0
Date: Fri, 28 Oct 2022 07:45:57 +0000
Message-ID: <197339.rc1007757285@nixpkgs.nixlore.dev>
In-Reply-To: <197339.patch.419a8c3943f3@nixpkgs.nixlore.dev>
References: <197339@nixpkgs.nixlore.dev> <197339.patch.419a8c3943f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197339#discussion_r1007757285
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xcwd/default.nix b/pkgs/tools/X11/xcwd/default.nix
> @@ -1,14 +1,14 @@
>  { lib, stdenv, fetchFromGitHub, libX11 }:
>  
>  stdenv.mkDerivation {

```suggestion
stdenv.mkDerivation rec {
```
