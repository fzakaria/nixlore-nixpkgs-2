From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protobuf: add cmake builder, protobuf3_2{0,1}: init
Date: Thu, 14 Jul 2022 18:06:26 +0000
Message-ID: <169497.rc921438702@nixpkgs.nixlore.dev>
In-Reply-To: <169497.patch.b35b2335da96@nixpkgs.nixlore.dev>
References: <169497@nixpkgs.nixlore.dev> <169497.patch.b35b2335da96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169497#discussion_r921438702
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/protobuf/generic-v3-cmake.nix b/pkgs/development/libraries/protobuf/generic-v3-cmake.nix
> @@ -0,0 +1,108 @@
> +# The cmake version of this build is meant to enable both cmake and .pc being exported
> +# this is important because grpc exports a .cmake file which also expects for protobuf
> +# to have been exported through cmake as well.
> +{ lib, stdenv

```suggestion
{ lib
, stdenv
```
