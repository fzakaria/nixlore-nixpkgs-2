From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-tauri-bundler: init at 0.9.3
Date: Thu, 29 Oct 2020 17:58:14 +0000
Message-ID: <102064.rc514458756@nixpkgs.nixlore.dev>
In-Reply-To: <102064.patch.4c0f00713535@nixpkgs.nixlore.dev>
References: <102064@nixpkgs.nixlore.dev> <102064.patch.4c0f00713535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102064#discussion_r514458756
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/cargo-tauri-bundler/default.nix b/pkgs/tools/package-management/cargo-tauri-bundler/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    Security
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = ''Cargo subcommand "tauri-bundler": wrap Rust executables in OS-specific app bundles'';
> +    homepage = "https://github.com/tauri-apps/tauri";
> +    license = with licenses; [ mit ];
> +    platforms = with platforms; unix ++ darwin ++ windows;

Missing maintainer.
Not sure why this those not eval though.
