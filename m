From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigmod: init at 90
Date: Mon, 20 Feb 2023 16:59:08 +0000
Message-ID: <217229.rc1112183656@nixpkgs.nixlore.dev>
In-Reply-To: <217229.rc1112140810@nixpkgs.nixlore.dev>
References: <217229@nixpkgs.nixlore.dev> <217229.rc1112140810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217229#discussion_r1112183656
X-GitHub-Login: paveloom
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

Is that a prerequisite? Otherwise, I can add a `FIXME` comment here if you'd like.
