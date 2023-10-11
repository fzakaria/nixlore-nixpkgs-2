From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vcpkg: init at 2023.10.19
Date: Wed, 11 Oct 2023 16:55:45 +0000
Message-ID: <251465.rc1355378124@nixpkgs.nixlore.dev>
In-Reply-To: <251465@nixpkgs.nixlore.dev>
References: <251465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251465#discussion_r1355378124
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vcpkg/default.nix b/pkgs/development/tools/vcpkg/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +      VCPKG_ROOT="@out@/share/vcpkg" ${vcpkg-tool}/bin/vcpkg \
> +        --x-downloads-root=$vcpkg_writable_path/downloads \
> +        --x-buildtrees-root=$vcpkg_writable_path/buildtrees \
> +        --x-packages-root=$vcpkg_writable_path/packages \
> +        "$@"
> +      '';
> +    in ''

don't forget runHook
