From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libkml: bump to unreleased version for test suite fix
Date: Mon, 08 Nov 2021 14:47:30 +0000
Message-ID: <145071.rc744794800@nixpkgs.nixlore.dev>
In-Reply-To: <145071.rc744733262@nixpkgs.nixlore.dev>
References: <145071@nixpkgs.nixlore.dev> <145071.rc744733262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145071#discussion_r744794800
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libkml/default.nix b/pkgs/development/libraries/libkml/default.nix
> @@ -11,13 +11,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "libkml";
> -  version = "1.3.0";
> +  version = "unstable-2017-01-15"; # Last release is 1.3.0

```suggestion
  version = "unstable-2017-01-15";
```
