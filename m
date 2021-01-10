From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorflow_2: 2.3.2 -> 2.4.0
Date: Sun, 10 Jan 2021 09:37:10 +0000
Message-ID: <108923.rc554539944@nixpkgs.nixlore.dev>
In-Reply-To: <108923.patch.69d1e62b36bf@nixpkgs.nixlore.dev>
References: <108923@nixpkgs.nixlore.dev> <108923.patch.69d1e62b36bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108923#discussion_r554539944
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -135,18 +135,17 @@ let
> [...]
> +      boringssl
>        jsoncpp
> -      pkgs.protobuf
>        curl
> +      pybind11
>        snappy
> -      flatbuffers
> +      pkgs.flatbuffers

```suggestion
      flatbuffers
```

Pleas inherit flatbuffers in top-level.
