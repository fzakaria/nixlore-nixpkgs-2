From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kvmtool: init at 2021-12-14
Date: Fri, 08 Apr 2022 16:33:39 +0000
Message-ID: <167618.rc846302629@nixpkgs.nixlore.dev>
In-Reply-To: <167618.rc846011216@nixpkgs.nixlore.dev>
References: <167618@nixpkgs.nixlore.dev> <167618.rc846011216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167618#discussion_r846302629
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/kvmtool/default.nix b/pkgs/applications/virtualization/kvmtool/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +stdenv.mkDerivation {
> +  pname = "kvmtool";
> +  version = "2021-12-14";
> +
> +  src = fetchgit {
> +    url = "https://git.kernel.org/pub/scm/linux/kernel/git/will/kvmtool.git";
> +    rev = "cdd7d8cc0109bb8e2a0a04c5fe904b5ad4f07a80";

Right, there are newer commits! I was looking at https://github.com/kvmtool/kvmtool which hasn't synced up yet.
