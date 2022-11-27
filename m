From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] miopen: init at 2.18.0-5.3.3
Date: Sun, 27 Nov 2022 13:37:55 +0000
Message-ID: <202476.rc1032933662@nixpkgs.nixlore.dev>
In-Reply-To: <202476.rc1032929330@nixpkgs.nixlore.dev>
References: <202476@nixpkgs.nixlore.dev> <202476.rc1032929330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202476#discussion_r1032933662
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/miopen/default.nix b/pkgs/development/libraries/miopen/default.nix
> @@ -0,0 +1,215 @@
> [...]
> +    half
> +    boost
> +    sqlite
> +    bzip2
> +  ] ++ lib.optionals buildDocs [
> +    latex
> +    doxygen
> +    sphinx

There are a few other derivations that build documentation so it might be easier to merge this as-is and then I'll submit a ``rocm-related`` PR concerning ``sphinxHook``.
The directories are all over the place for ROCm, so I'm not entirely sure one solution will work for all of them.
