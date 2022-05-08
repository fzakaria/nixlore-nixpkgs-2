From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autoconf: build offline html documentation
Date: Sun, 08 May 2022 22:43:48 +0000
Message-ID: <172103.rc867550923@nixpkgs.nixlore.dev>
In-Reply-To: <172103.patch.c92da1d050db@nixpkgs.nixlore.dev>
References: <172103@nixpkgs.nixlore.dev> <172103.patch.c92da1d050db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172103#discussion_r867550923
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/autoconf/default.nix b/pkgs/development/tools/misc/autoconf/default.nix
> @@ -8,6 +8,7 @@
>  stdenv.mkDerivation rec {
>    pname = "autoconf";
>    version = "2.71";
> +  outputs = ["out" "doc"];

```suggestion
  outputs = [ "out" "doc" ];
```
