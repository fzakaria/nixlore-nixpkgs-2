From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Thu, 06 Jul 2023 15:46:10 +0000
Message-ID: <241741.rc1254624430@nixpkgs.nixlore.dev>
In-Reply-To: <241741.rc1254435934@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev> <241741.rc1254435934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#discussion_r1254624430
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/zig-packages/build-zig-package/default.nix b/pkgs/development/zig-packages/build-zig-package/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +, ...
> +}@attrs:
> +
> +stdenv.mkDerivation (attrs // {
> +  inherit strictDeps enableParallelBuilding;
> +  nativeBuildInputs = [ zig ] ++ nativeBuildInputs;
> +
> +  postConfigure = ''

Oh
