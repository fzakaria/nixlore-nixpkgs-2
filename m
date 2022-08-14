From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: init at 1.12.1 (resurrected)
Date: Sun, 14 Aug 2022 19:22:58 +0000
Message-ID: <186643.rc945332326@nixpkgs.nixlore.dev>
In-Reply-To: <186643.rc945329470@nixpkgs.nixlore.dev>
References: <186643@nixpkgs.nixlore.dev> <186643.rc945329470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186643#discussion_r945332326
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +, nlohmann_json
> +, boost
> +, oneDNN
> +, gtest
> +}:
> +
> +let
> +  abseil = fetchurl {

I think that makes it more difficult to see that this is the case. You should add a comment explaining it instead.
