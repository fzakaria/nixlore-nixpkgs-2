From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] huggle: init at 3.4.10
Date: Sat, 15 Oct 2022 14:15:32 +0000
Message-ID: <194946.rc996312118@nixpkgs.nixlore.dev>
In-Reply-To: <194946.patch.075649e87cf4@nixpkgs.nixlore.dev>
References: <194946@nixpkgs.nixlore.dev> <194946.patch.075649e87cf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194946#discussion_r996312118
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/huggle/default.nix b/pkgs/applications/misc/huggle/default.nix
> @@ -0,0 +1,141 @@
> [...]
> +      -DWEB_ENGINE=ON \
> +      -DBUILD_SHARED_LIBS=OFF \
> +      -Wno-dev \
> +      -DHUGGLE_EXT=TRUE \
> +
> +    make -C build
> +    runHook postBuild
> +  '';

Please use cmakeFlags
