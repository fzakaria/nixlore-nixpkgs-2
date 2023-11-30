From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] contour: 0.3.1.200 -> 0.3.12.262
Date: Thu, 30 Nov 2023 23:03:36 +0000
Message-ID: <238711.rc1411393435@nixpkgs.nixlore.dev>
In-Reply-To: <238711.patch.8f5dd15a66d2@nixpkgs.nixlore.dev>
References: <238711@nixpkgs.nixlore.dev> <238711.patch.8f5dd15a66d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238711#discussion_r1411393435
X-GitHub-Login: pbsds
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

please set `platforms`
