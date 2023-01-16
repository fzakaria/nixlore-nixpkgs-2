From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] rocm-related: implement more derivations
Date: Mon, 16 Jan 2023 12:53:50 +0000
Message-ID: <206995.rc1071209059@nixpkgs.nixlore.dev>
In-Reply-To: <206995.patch.6e5020704269@nixpkgs.nixlore.dev>
References: <206995@nixpkgs.nixlore.dev> <206995.patch.6e5020704269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206995#discussion_r1071209059
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/rocgdb/default.nix b/pkgs/development/tools/misc/rocgdb/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  nativeBuildInputs = [
> +    pkg-config
> +    texinfo # For makeinfo
> +  ];
> +
> +  buildInputs = [
> +    bison
> +    flex

flex should go to nativeBuildInputs. Maybe set strictDeps?
