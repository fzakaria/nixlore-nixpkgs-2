From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtile: cleanup
Date: Sat, 15 Jan 2022 01:39:21 +0000
Message-ID: <154839.rc785252324@nixpkgs.nixlore.dev>
In-Reply-To: <154839.patch.10c0cf6e4f20@nixpkgs.nixlore.dev>
References: <154839@nixpkgs.nixlore.dev> <154839.patch.10c0cf6e4f20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154839#discussion_r785252324
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/qtile/default.nix b/pkgs/applications/window-managers/qtile/default.nix
> @@ -33,13 +25,13 @@ let
>  
>      nativeBuildInputs = [

It's possible to move both `pkg-config` and `setuptools-scm` under the same `with python3Packages`, feel free to not do that though since it's confusing
