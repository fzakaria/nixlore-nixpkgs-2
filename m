From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bazel_6: init with a WIP implem
Date: Wed, 31 Aug 2022 14:57:11 +0000
Message-ID: <186106.rc959693501@nixpkgs.nixlore.dev>
In-Reply-To: <186106.patch.69c21d5bff54@nixpkgs.nixlore.dev>
References: <186106@nixpkgs.nixlore.dev> <186106.patch.69c21d5bff54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186106#discussion_r959693501
X-GitHub-Login: aherrmann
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

I agree with @layus's [comment](https://github.com/NixOS/nixpkgs/pull/186106#issuecomment-1231287176) that this is confusing. If the strange double meaning (`darwin = stdenv` on Linux) can't be avoided, then a comment explaining it may be helpful.
