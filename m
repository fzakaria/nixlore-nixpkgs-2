From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: init at 1.10.0 (resurrected)
Date: Sat, 15 Jan 2022 00:30:01 +0000
Message-ID: <155058.rc785241047@nixpkgs.nixlore.dev>
In-Reply-To: <155058.patch.708625f80a0c@nixpkgs.nixlore.dev>
References: <155058@nixpkgs.nixlore.dev> <155058.patch.708625f80a0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155058#discussion_r785241047
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -0,0 +1,107 @@
> +{ stdenv
> +, lib
> +, fetchFromGitHub
> +, fetchpatch
> +, runCommand
> +, patchutils
> +, pkgconfig

This alias was dropped
```suggestion
, pkg-config
```
