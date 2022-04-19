From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_aws-sdk-cpp:_1.9.150_=E2=86=92_1.9.238?=
Date: Tue, 19 Apr 2022 06:01:50 +0000
Message-ID: <169281.rc852623696@nixpkgs.nixlore.dev>
In-Reply-To: <169281.patch.f394cc6c547f@nixpkgs.nixlore.dev>
References: <169281@nixpkgs.nixlore.dev> <169281.patch.f394cc6c547f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169281#discussion_r852623696
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aws-sdk-cpp/default.nix b/pkgs/development/libraries/aws-sdk-cpp/default.nix
> @@ -82,12 +82,7 @@ stdenv.mkDerivation rec {
>  
>    patches = [
>      ./cmake-dirs.patch
> -
> -    # fix cmake config
> -    (fetchpatch {
> -      url = "https://github.com/aws/aws-sdk-cpp/commit/b102aaf5693c4165c84b616ab9ffb9edfb705239.diff";
> -      sha256 = "sha256-38QBo3MEFpyHPb8jZEURRPkoeu4DqWhVeErJayiHKF0=";

Upstreamed and present on newer version (since 1.9.167 or so)
