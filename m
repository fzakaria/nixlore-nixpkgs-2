From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nip2: Fix location of builtins by setting VIPSHOME
Date: Sun, 22 Aug 2021 15:52:26 +0000
Message-ID: <135309.rc693521418@nixpkgs.nixlore.dev>
In-Reply-To: <135309.patch.0317f6169219@nixpkgs.nixlore.dev>
References: <135309@nixpkgs.nixlore.dev> <135309.patch.0317f6169219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135309#discussion_r693521418
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/nip2/default.nix b/pkgs/tools/graphics/nip2/default.nix
> @@ -11,9 +25,24 @@ stdenv.mkDerivation rec {
>    };
>  
>    buildInputs =

```suggestion
  nativeBuildINputs = [
    bison
    flex
    pkg-config
    makeWrapper
  ];

  buildInputs = [
```
