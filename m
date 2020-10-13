From: "yanganto" <yanganto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.gitui: 0.9.1 -> 0.10.1
Date: Tue, 13 Oct 2020 02:26:45 +0000
Message-ID: <97374.rc503630635@nixpkgs.nixlore.dev>
In-Reply-To: <97374.rc503447755@nixpkgs.nixlore.dev>
References: <97374@nixpkgs.nixlore.dev> <97374.rc503447755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97374#discussion_r503630635
X-GitHub-Login: yanganto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/gitui/default.nix b/pkgs/applications/version-management/git-and-tools/gitui/default.nix
> @@ -1,24 +1,19 @@
> [...]
> -
> +{ stdenv, rustPlatform, fetchFromGitHub, libiconv, xorg, python3, Security }:
>  rustPlatform.buildRustPackage rec {
>    pname = "gitui";
> -  version = "0.9.1";
> -
> -  src = fetchFromGitHub {
> +  version = "0.10.1";  src = fetchFromGitHub {

Thanks. ^_^
