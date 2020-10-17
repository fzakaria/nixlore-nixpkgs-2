From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-vanity-hash: init at 2020-02-26
Date: Sat, 17 Oct 2020 14:32:53 +0000
Message-ID: <95717.rc506949119@nixpkgs.nixlore.dev>
In-Reply-To: <95717.rc506948423@nixpkgs.nixlore.dev>
References: <95717@nixpkgs.nixlore.dev> <95717.rc506948423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95717#discussion_r506949119
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-vanity-hash/default.nix b/pkgs/applications/version-management/git-and-tools/git-vanity-hash/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchFromGitHub, rustPlatform }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "git-vanity-hash-unstable";
> +  version = "2020-02-26";

Another nixpkgs committer agreed with me that it should be in the version.
