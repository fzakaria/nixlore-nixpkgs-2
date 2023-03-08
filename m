From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libbacktrace: Add support for NIX_DEBUG_INFO_DIRS
Date: Wed, 08 Mar 2023 13:08:01 +0000
Message-ID: <207611.rc1129403143@nixpkgs.nixlore.dev>
In-Reply-To: <207611.patch.1e0384829d14@nixpkgs.nixlore.dev>
References: <207611@nixpkgs.nixlore.dev> <207611.patch.1e0384829d14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207611#discussion_r1129403143
X-GitHub-Login: Twey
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

While we're adding patches, could we include https://github.com/ianlancetaylor/libbacktrace/pull/92?  This would be helpful for other nixpkgs packages to depend on libbacktrace without relying on the cc-wrapper include path generation.
