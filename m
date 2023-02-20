From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigmod: init at 90
Date: Mon, 20 Feb 2023 16:15:42 +0000
Message-ID: <217229.rc1112140810@nixpkgs.nixlore.dev>
In-Reply-To: <217229@nixpkgs.nixlore.dev>
References: <217229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217229#discussion_r1112140810
X-GitHub-Login: SuperSandro2000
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

We should put this into a setup hook for zig in another PR.
