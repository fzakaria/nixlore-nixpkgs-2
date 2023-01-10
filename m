From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: 15.6.2 -> 15.7.2
Date: Tue, 10 Jan 2023 12:45:59 +0000
Message-ID: <207127.rc1065742998@nixpkgs.nixlore.dev>
In-Reply-To: <207127.patch.8af85f7485f9@nixpkgs.nixlore.dev>
References: <207127@nixpkgs.nixlore.dev> <207127.patch.8af85f7485f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207127#discussion_r1065742998
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab/default.nix b/pkgs/applications/version-management/gitlab/default.nix
> @@ -1,7 +1,7 @@
>  { stdenv, lib, fetchurl, fetchpatch, fetchFromGitLab, bundlerEnv
>  , ruby, tzdata, git, nettools, nixosTests, nodejs, openssl
> -, gitlabEnterprise ? false, callPackage, yarn
> -, fixup_yarn_lock, replace, file, cacert, fetchYarnDeps, makeWrapper
> +, gitlabEnterprise ? false, callPackage, yarn, runCommand

`runCommand` doesn't seem to be used.
