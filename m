From: "christianparpart" <christianparpart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] contour: 0.3.1.200 -> 0.3.12.262
Date: Fri, 01 Dec 2023 09:26:18 +0000
Message-ID: <238711.rc1411829964@nixpkgs.nixlore.dev>
In-Reply-To: <238711.rc1411393435@nixpkgs.nixlore.dev>
References: <238711@nixpkgs.nixlore.dev> <238711.rc1411393435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238711#discussion_r1411829964
X-GitHub-Login: christianparpart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libunicode/default.nix b/pkgs/development/libraries/libunicode/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cmake python3 ];
> +  buildInputs = [ catch2 fmt ];
> +
> +  cmakeFlags = [ "-DLIBUNICODE_UCD_DIR=${ucd-src}" ];
> +
> +  meta = with lib; {

NB: we test on x86-64 and on ARM64
