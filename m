From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protobuf: add cmake builder, protobuf3_2{0,1}: init
Date: Thu, 14 Jul 2022 18:07:01 +0000
Message-ID: <169497.rc921439139@nixpkgs.nixlore.dev>
In-Reply-To: <169497.patch.b35b2335da96@nixpkgs.nixlore.dev>
References: <169497@nixpkgs.nixlore.dev> <169497.patch.b35b2335da96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169497#discussion_r921439139
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/protobuf/generic-v3-cmake.nix b/pkgs/development/libraries/protobuf/generic-v3-cmake.nix
> @@ -0,0 +1,108 @@
> [...]
> +}:
> +
> +let
> +  mkProtobufDerivation = buildProtobuf: stdenv: stdenv.mkDerivation {
> +    pname = "protobuf";
> +    inherit version;
> +
> +    # make sure you test also -A pythonPackages.protobuf

```suggestion
    # make sure you to also test nix-build -A pythonPackages.protobuf
```
