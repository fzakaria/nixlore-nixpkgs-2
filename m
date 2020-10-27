From: "adelbertc" <adelbertc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tvm: init at 0.7.0
Date: Tue, 27 Oct 2020 17:15:48 +0000
Message-ID: <101728.rc512877330@nixpkgs.nixlore.dev>
In-Reply-To: <101728.rc512827136@nixpkgs.nixlore.dev>
References: <101728@nixpkgs.nixlore.dev> <101728.rc512827136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101728#discussion_r512877330
X-GitHub-Login: adelbertc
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

Happy to make the change, may I ask the reasoning? Doesn't `fetchFromGitHub` delegate to fetchgit`, the primary differences being ability to clone private repos (not relevant in this case) and not doing a submodule clone by default?
