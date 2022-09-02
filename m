From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bazel_6: init with a WIP implem
Date: Fri, 02 Sep 2022 10:57:29 +0000
Message-ID: <186106.rc961554856@nixpkgs.nixlore.dev>
In-Reply-To: <186106.rc959693501@nixpkgs.nixlore.dev>
References: <186106@nixpkgs.nixlore.dev> <186106.rc959693501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186106#discussion_r961554856
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/cpp-test.nix b/pkgs/development/tools/build-managers/bazel/cpp-test.nix
> @@ -2,7 +2,8 @@
>    bazel
>  , bazelTest
>  , bazel-examples
> -, gccStdenv
> +, stdenv
> +, darwin

As this is in the tests, and not in the main bazel_6 derivation, I think we can ignore this for now. Unless it changes the test significantly ?
