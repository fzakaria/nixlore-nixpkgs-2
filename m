From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-vanity-hash: init at 2020-02-26
Date: Sat, 17 Oct 2020 21:07:56 +0000
Message-ID: <95717.rc506984299@nixpkgs.nixlore.dev>
In-Reply-To: <95717.rc506948423@nixpkgs.nixlore.dev>
References: <95717@nixpkgs.nixlore.dev> <95717.rc506948423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95717#discussion_r506984299
X-GitHub-Login: KAction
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

Updated.
