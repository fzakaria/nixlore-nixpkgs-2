From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: init at 1.12.1 (resurrected)
Date: Sun, 14 Aug 2022 16:27:03 +0000
Message-ID: <186643.rc945313167@nixpkgs.nixlore.dev>
In-Reply-To: <186643.rc945298901@nixpkgs.nixlore.dev>
References: <186643@nixpkgs.nixlore.dev> <186643.rc945298901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186643#discussion_r945313167
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -0,0 +1,151 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +    python3
> +  ];
> +
> +  patches = [
> +    (fetchpatch {

added comment
