From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: add execlog parser
Date: Mon, 15 Mar 2021 15:50:38 +0000
Message-ID: <111975.rc594457528@nixpkgs.nixlore.dev>
In-Reply-To: <111975.patch.0b9f90ef5f2c@nixpkgs.nixlore.dev>
References: <111975@nixpkgs.nixlore.dev> <111975.patch.0b9f90ef5f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111975#discussion_r594457528
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_3/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_3/default.nix
> @@ -22,6 +22,8 @@
>  , file
>  , substituteAll
>  , writeTextFile
> +# for execlog binary
> +, openjdk

no need to introduce a third JDK, we already have `buildJdk` and `runJdk`, just use the latter.
