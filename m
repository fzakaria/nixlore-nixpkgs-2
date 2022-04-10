From: "ztmr" <ztmr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] yottadb: init at r2.02, nixos/yottadb: init
Date: Sun, 10 Apr 2022 16:46:41 +0000
Message-ID: <167220.rc846806246@nixpkgs.nixlore.dev>
In-Reply-To: <167220.rc846037411@nixpkgs.nixlore.dev>
References: <167220@nixpkgs.nixlore.dev> <167220.rc846037411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167220#discussion_r846806246
X-GitHub-Login: ztmr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/yottadb/default.nix b/pkgs/development/yottadb/default.nix
> @@ -0,0 +1,168 @@
> [...]
> +  pname = "yottadb";
> +  version = "r1.34";
> +
> +  src = fetchFromGitLab {
> +    owner = "YottaDB";
> +    repo = "DB/YDB";
> +    rev = "${version}";
> +    leaveDotGit = true;

It does not -- git metadata is used to generate version information at build time.
