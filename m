From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigmod: init at 90
Date: Mon, 20 Feb 2023 20:38:20 +0000
Message-ID: <217229.rc1112303940@nixpkgs.nixlore.dev>
In-Reply-To: <217229.rc1112140810@nixpkgs.nixlore.dev>
References: <217229@nixpkgs.nixlore.dev> <217229.rc1112140810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217229#discussion_r1112303940
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/zigmod/default.nix b/pkgs/development/tools/zigmod/default.nix
> @@ -0,0 +1,163 @@
> [...]
> +  '';
> +
> +  postUnpack = ''
> +    ${copyDeps}
> +  '';
> +
> +  preBuild = ''
> +    export XDG_CACHE_HOME="$(mktemp -d)"

He is just commenting about the Zig compiler, not your package.
