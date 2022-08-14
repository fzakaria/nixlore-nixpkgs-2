From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: init at 1.12.1 (resurrected)
Date: Sun, 14 Aug 2022 14:33:15 +0000
Message-ID: <186643.rc945299330@nixpkgs.nixlore.dev>
In-Reply-To: <186643.patch.9a01999289ca@nixpkgs.nixlore.dev>
References: <186643@nixpkgs.nixlore.dev> <186643.patch.9a01999289ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186643#discussion_r945299330
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -0,0 +1,151 @@
> [...]
> +
> +  cmakeDir = "../cmake";
> +
> +  cmakeFlags = [
> +    "-Donnxruntime_PREFER_SYSTEM_LIB=ON"
> +    "-Donnxruntime_BUILD_SHARED_LIB=ON"
> +    "-Donnxruntime_ENABLE_LTO=ON"
> +    "-Donnxruntime_BUILD_UNIT_TESTS=OFF"

Any chance we could enable running unit tests? If not, I think a comment explaining why should be added.
