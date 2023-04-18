From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update JAX and fix aarch64-darwin build
Date: Tue, 18 Apr 2023 16:34:53 +0000
Message-ID: <219778.rc1170302113@nixpkgs.nixlore.dev>
In-Reply-To: <219778.patch.3fa9f1f00e32@nixpkgs.nixlore.dev>
References: <219778@nixpkgs.nixlore.dev> <219778.patch.3fa9f1f00e32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219778#discussion_r1170302113
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/bin.nix b/pkgs/development/python-modules/jaxlib/bin.nix
> @@ -50,21 +50,21 @@ let
>    cpuSrcs = {
>      "x86_64-linux" = fetchurl {
>        url = "https://storage.googleapis.com/jax-releases/nocuda/jaxlib-${version}-cp310-cp310-manylinux2014_x86_64.whl";

> cp310-cp310

Should we also account for `pythonVersion`?
