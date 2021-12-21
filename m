From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_4: 4.2.1 -> 4.2.2
Date: Tue, 21 Dec 2021 05:01:35 +0000
Message-ID: <151503.rc772829235@nixpkgs.nixlore.dev>
In-Reply-To: <151503.rc772817093@nixpkgs.nixlore.dev>
References: <151503@nixpkgs.nixlore.dev> <151503.rc772817093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151503#discussion_r772829235
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_4/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_4/default.nix
> @@ -214,14 +214,6 @@ stdenv.mkDerivation rec {
> [...]
> -
> -    # On macOS Monterey, protoc segfaults.
> -    # Issue: https://github.com/bazelbuild/bazel/issues/14216
> -    # Fix: https://github.com/bazelbuild/bazel/pull/14275
> -    (fetchpatch {
> -      url = "https://github.com/bazelbuild/bazel/commit/ae0a6c98d4f94abedbedb2d51c27de5febd7df67.patch";
> -      sha256 = "sha256-YcdxqjTMGI86k1wgFqxJqghv0kknAjlFQFpt4VccCTE=";
> -    })

Oh right, the cherry pick would have a different commit hash, all good!
