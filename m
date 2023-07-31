From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hmcl: init at 3.5.5
Date: Mon, 31 Jul 2023 08:59:27 +0000
Message-ID: <246317.rc1278991549@nixpkgs.nixlore.dev>
In-Reply-To: <246317.rc1278955104@nixpkgs.nixlore.dev>
References: <246317@nixpkgs.nixlore.dev> <246317.rc1278955104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246317#discussion_r1278991549
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hmcl/default.nix b/pkgs/games/hmcl/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +let
> +  version = "3.5.5";
> +  icon = fetchurl {
> +    url = "https://github.com/huanghongxun/HMCL/raw/release-${version}/HMCLauncher/HMCL/HMCL.ico";
> +    hash = "z7pc97nxz89gf42fm3pbd0mib2qdf67g";
> +  };
> +in
> +stdenv.mkDerivation rec {

I used `finalAttrs`
