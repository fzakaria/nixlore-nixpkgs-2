From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel: 3.3.1 -> 3.7.2
Date: Mon, 30 Nov 2020 21:09:31 +0000
Message-ID: <105439.rc532904877@nixpkgs.nixlore.dev>
In-Reply-To: <105439.rc532815797@nixpkgs.nixlore.dev>
References: <105439@nixpkgs.nixlore.dev> <105439.rc532815797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105439#discussion_r532904877
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_3/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_3/default.nix
> @@ -169,8 +171,6 @@ stdenv.mkDerivation rec {
>    sourceRoot = ".";
>  
>    patches = [
> -    ./python-shebang.patch

Removed the patch file and added a note + link in the commit message.
