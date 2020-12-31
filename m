From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: refactor
Date: Thu, 31 Dec 2020 22:02:33 +0000
Message-ID: <105877.rc550697364@nixpkgs.nixlore.dev>
In-Reply-To: <105877.patch.90b7ca268557@nixpkgs.nixlore.dev>
References: <105877@nixpkgs.nixlore.dev> <105877.patch.90b7ca268557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105877#discussion_r550697364
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/coq.section.md b/doc/languages-frameworks/coq.section.md
> @@ -1,40 +1,70 @@
> [...]
> -  src = fetchFromGitHub {
> -    owner = "math-comp";
> -    repo = "multinomials";
> -    rev = version;
> -    sha256 = "1qmbxp1h81cy3imh627pznmng0kvv37k4hrwi2faa101s6bcx55m";
> -  };
> +{ coq, mkCoqDerivation, mathcomp, mathcomp-finmap, mathcomp-bigenough,
> +  stdenv, lib, fetchFromGitHub, version ? null }:

Is `stdenv` used somewhere?
