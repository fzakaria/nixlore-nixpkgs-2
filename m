From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: init at 1.12.1 (resurrected)
Date: Sun, 14 Aug 2022 18:45:49 +0000
Message-ID: <186643.rc945328500@nixpkgs.nixlore.dev>
In-Reply-To: <186643.patch.9a01999289ca@nixpkgs.nixlore.dev>
References: <186643@nixpkgs.nixlore.dev> <186643.patch.9a01999289ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186643#discussion_r945328500
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +, oneDNN
> +, gtest
> +}:
> +
> +let
> +  abseil = fetchurl {
> +    url = "https://github.com/abseil/abseil-cpp/archive/refs/tags/20211102.0.zip";
> +    sha1 = "ce61532df974d00025b1220408ce1c900d81baf2";

Please change this to a `sha256` hash instead.
