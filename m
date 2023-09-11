From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] der-ascii: init at unstable-2022-01-18
Date: Mon, 11 Sep 2023 18:33:46 +0000
Message-ID: <215137.rc1321923391@nixpkgs.nixlore.dev>
In-Reply-To: <215137.patch.d5f2be64d01c@nixpkgs.nixlore.dev>
References: <215137@nixpkgs.nixlore.dev> <215137.patch.d5f2be64d01c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215137#discussion_r1321923391
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/der-ascii/default.nix b/pkgs/tools/security/der-ascii/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule {
> +  pname = "der-ascii";
> +  version = "unstable-2022-01-18";

The upstream has been convinced to tag a 0.1.0 release (some caveats w.r.t semver expectations discussed in this thread: https://github.com/google/der-ascii/issues/23)
