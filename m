From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libbacktrace: Add support for NIX_DEBUG_INFO_DIRS
Date: Wed, 08 Mar 2023 23:30:53 +0000
Message-ID: <207611.rc1130198775@nixpkgs.nixlore.dev>
In-Reply-To: <207611.rc1129403143@nixpkgs.nixlore.dev>
References: <207611@nixpkgs.nixlore.dev> <207611.rc1129403143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207611#discussion_r1130198775
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbacktrace/default.nix b/pkgs/development/libraries/libbacktrace/default.nix
> @@ -1,22 +1,52 @@
> [...]
> +    # Support multiple debug dirs.
> +    # https://github.com/ianlancetaylor/libbacktrace/pull/100
> +    ./0002-libbacktrace-Allow-configuring-debug-dir.patch
> +    ./0003-libbacktrace-Support-multiple-build-id-directories.patch
> +
> +    # Support NIX_DEBUG_INFO_DIRS environment variable.
> +    ./0004-libbacktrace-Support-NIX_DEBUG_INFO_DIRS-environment.patch
> +  ];

Would not other software need to rely on this for it to be useful? I would not expect other projects to rely on it until it is supported upstream (unless the developer does not realize they are relying on their distro’s patches).
