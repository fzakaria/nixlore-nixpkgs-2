From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigmod: init at 90
Date: Mon, 12 Jun 2023 11:07:07 +0000
Message-ID: <217229.rc1226485030@nixpkgs.nixlore.dev>
In-Reply-To: <217229@nixpkgs.nixlore.dev>
References: <217229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217229#discussion_r1226485030
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/zigmod/default.nix b/pkgs/development/tools/zigmod/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +  '';
> +
> +  depsDir = "zig-cache/zigmod";
> +
> +  deps = stdenv.mkDerivation {
> +    inherit src postUnpack preBuild;
> +
> +    name = pname + "-" + version + "-deps.tar.gz";

Use pname+version
