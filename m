From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tvm: init at 0.7.0
Date: Tue, 27 Oct 2020 18:58:53 +0000
Message-ID: <101728.rc512951150@nixpkgs.nixlore.dev>
In-Reply-To: <101728.rc512827136@nixpkgs.nixlore.dev>
References: <101728@nixpkgs.nixlore.dev> <101728.rc512827136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101728#discussion_r512951150
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/tvm/default.nix b/pkgs/development/compilers/tvm/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchgit, cmake, git }:
> +stdenv.mkDerivation rec {
> +  pname = "tvm";
> +  version = "0.7.0";
> +  src = fetchgit {

Yes, but anyway `fetchFromGitHub` is more appropriate function for packages from GitHub.
