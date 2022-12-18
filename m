From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.autofaiss: init at 2.15.3
Date: Sun, 18 Dec 2022 01:37:28 +0000
Message-ID: <206352.rc1051509019@nixpkgs.nixlore.dev>
In-Reply-To: <206352.patch.54d172dfd763@nixpkgs.nixlore.dev>
References: <206352@nixpkgs.nixlore.dev> <206352.patch.54d172dfd763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206352#discussion_r1051509019
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/autofaiss/default.nix b/pkgs/development/python-modules/autofaiss/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  nativeBuildInputs = [ pythonRelaxDepsHook ];
> +
> +  pythonRemoveDeps = [
> +    # The `dataclasses` packages is a python2-only backport, unnecessary in
> +    # python3.
> +    "dataclasses"
> +    # We call it faiss, not faiss-cpu.

It does not matter what the package in nixpkgs is named as long as the name internally matches.
