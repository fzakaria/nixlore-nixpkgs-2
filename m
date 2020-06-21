From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_lepton:_1.2.1_=E2=86=92_git-2019-08-20?=
Date: Sun, 21 Jun 2020 17:14:20 +0000
Message-ID: <90977.rc443238938@nixpkgs.nixlore.dev>
In-Reply-To: <90977.patch.b48a4514ca63@nixpkgs.nixlore.dev>
References: <90977@nixpkgs.nixlore.dev> <90977.patch.b48a4514ca63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90977#discussion_r443238938
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/lepton/default.nix b/pkgs/tools/graphics/lepton/default.nix
> @@ -1,14 +1,14 @@
>  { stdenv, fetchFromGitHub, cmake, git, glibc }:
>  
>  stdenv.mkDerivation rec {
> -  version = "1.2.1";
> +  version = "git-2019-08-20";
>    pname = "lepton";

please set `pname` to `lepton-unstable` and simply use the date as `version`. See: https://github.com/NixOS/nixpkgs/issues/68518
```suggestion
  version = "2019-08-20";
  pname = "lepton-unstable";
```
besides that, LGTM
