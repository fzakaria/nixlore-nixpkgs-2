From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gittyup: init at 1.2.2
Date: Wed, 01 Mar 2023 03:03:44 +0000
Message-ID: <218846.rc1121077900@nixpkgs.nixlore.dev>
In-Reply-To: <218846.patch.82e3a36c576a@nixpkgs.nixlore.dev>
References: <218846@nixpkgs.nixlore.dev> <218846.patch.82e3a36c576a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218846#discussion_r1121077900
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gittyup/default.nix b/pkgs/applications/version-management/gittyup/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +  };
> +
> +  cmakeFlags = [
> +    "-DBUILD_SHARED_LIBS=OFF"
> +    "-DUSE_SYSTEM_CMARK=ON"
> +    "-DUSE_SYSTEM_GIT=ON"
> +    "-DUSE_SYSTEM_HUNSPELL=ON"
> +    # "-DUSE_SYSTEM_LIBGIT2=ON" # upstream uses its own fork of libgit2

1. Is this settable?
2. Why not use OFF instead of comment?
