From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] (linux_testing_)bcachefs(-tools): 5.9.0-2020.11.20 -> 5.13-2021-07-08
Date: Sun, 23 May 2021 00:27:43 +0000
Message-ID: <123765.rc637466836@nixpkgs.nixlore.dev>
In-Reply-To: <123765.rc636726647@nixpkgs.nixlore.dev>
References: <123765@nixpkgs.nixlore.dev> <123765.rc636726647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123765#discussion_r637466836
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bcachefs-tools/default.nix b/pkgs/tools/filesystems/bcachefs-tools/default.nix
> @@ -6,13 +6,13 @@ assert fuseSupport -> fuse3 != null;
>  
>  stdenv.mkDerivation {
>    pname = "bcachefs-tools";
> -  version = "2020-11-17";
> +  version = "2021-05-20";

Taking a closer look at the [manual](https://nixos.org/manual/nixpkgs/unstable/#sec-package-naming) it seems like it belongs into the name instead.
