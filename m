From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] relpipe: init at 0.17.1
Date: Tue, 10 Aug 2021 05:54:48 +0000
Message-ID: <89787.rc685710964@nixpkgs.nixlore.dev>
In-Reply-To: <89787.patch.bbb1f4ac2f34@nixpkgs.nixlore.dev>
References: <89787@nixpkgs.nixlore.dev> <89787.patch.bbb1f4ac2f34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89787#discussion_r685710964
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/relpipe/default.nix b/pkgs/tools/text/relpipe/default.nix
> @@ -0,0 +1,192 @@
> +{ lib, stdenv, fetchhg, cmake, pkg-config, installShellFiles, symlinkJoin,
> +  xercesc, libxmlxx, guile_2_2, unixODBC, python36, libjack2 }:
> +# Build instructions: https://relational-pipes.globalcode.info/v_0/release-v0.16.xhtml
> +let

Put the `version here, and inherit it downwards.

```suggestion
let
  version = "0.17.1";
```

So it will be visible in the final derivation.
