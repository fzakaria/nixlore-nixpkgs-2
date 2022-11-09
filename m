From: "considerate" <considerate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udpreplay: init at 1.0.0
Date: Wed, 09 Nov 2022 09:27:49 +0000
Message-ID: <199467.rc1017680088@nixpkgs.nixlore.dev>
In-Reply-To: <199467.rc1017149547@nixpkgs.nixlore.dev>
References: <199467@nixpkgs.nixlore.dev> <199467.rc1017149547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199467#discussion_r1017680088
X-GitHub-Login: considerate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/udpreplay/default.nix b/pkgs/tools/networking/udpreplay/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, cmake, libpcap, fetchgit, lib }:
> +stdenv.mkDerivation rec {
> +  name = "updreplay";
> +  version = "1.0.0";
> +  buildInputs = [ cmake libpcap ];
> +  src = fetchgit {

Initially I couldn't get `fetchFromGitHub` working (I initially specified a commit hash instead of the v1.0.0 tag) and thus opted for fetchgit. However, trying again now I was able to use `fetchFromGitHub` just fine.
