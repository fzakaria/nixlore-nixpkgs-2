From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sensible-utils: init at 0.0.18
Date: Tue, 20 Jun 2023 09:42:04 +0000
Message-ID: <237715.rc1235014089@nixpkgs.nixlore.dev>
In-Reply-To: <237715.patch.317c072d7de1@nixpkgs.nixlore.dev>
References: <237715@nixpkgs.nixlore.dev> <237715.patch.317c072d7de1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237715#discussion_r1235014089
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sensible-utils/default.nix b/pkgs/tools/misc/sensible-utils/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  pname = "sensible-utils";
> +  version = "0.0.18";
> +in
> +stdenv.mkDerivation rec {
> +  inherit pname version;
> +
> +  # https://salsa.debian.org/debian/sensible-utils
> +  src = fetchgit {

We can't use fetchFromGitLab?
