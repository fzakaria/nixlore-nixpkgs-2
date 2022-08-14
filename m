From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: init at 1.12.1 (resurrected)
Date: Sun, 14 Aug 2022 14:29:33 +0000
Message-ID: <186643.rc945298785@nixpkgs.nixlore.dev>
In-Reply-To: <186643.patch.9a01999289ca@nixpkgs.nixlore.dev>
References: <186643@nixpkgs.nixlore.dev> <186643.patch.9a01999289ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186643#discussion_r945298785
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -0,0 +1,151 @@
> [...]
> +      extensible architecture to continually address the latest developments
> +      in AI and Deep Learning. ONNX Runtime stays up to date with the ONNX
> +      standard with complete implementation of all ONNX operators, and
> +      supports all ONNX releases (1.2+) with both future and backwards
> +      compatibility.
> +    '';
> +    homepage = "https://github.com/microsoft/onnxruntime";
> +    changelog = "https://github.com/microsoft/onnxruntime/releases";

Pinning this to the version packaged makes it a bit easier for the end user to get the changelog relevant to them.
```suggestion
    changelog = "https://github.com/microsoft/onnxruntime/releases/tag/v${version}"
```
