From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: 1.13.1 -> 1.15.1 and build on Darwin
Date: Sat, 10 Jun 2023 13:23:56 +0000
Message-ID: <226734.rc1225360647@nixpkgs.nixlore.dev>
In-Reply-To: <226734.patch.a21ee82a38fa@nixpkgs.nixlore.dev>
References: <226734@nixpkgs.nixlore.dev> <226734.patch.a21ee82a38fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226734#discussion_r1225360647
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -1,59 +1,107 @@
> [...]
> +    rev = "v2.4.1";
> +    sha256 = "sha256-BYL7wxsYRI45l8C3VwxYIIocn5TzJnBtU0UZ9pHwwZw=";
> +  };
> +
> +  eigen = fetchFromGitLab {
> +    owner = "libeigen";
> +    repo = "eigen";
> +    # This commit is not part of master or any release!

thats not true anymore https://gitlab.com/libeigen/eigen/-/commit/d10b27fe37736d2944630ecd7557cefa95cf87c9
