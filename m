From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.torch-bin: 1.13.1 -> 2.0.0
Date: Tue, 11 Apr 2023 20:36:21 +0000
Message-ID: <221652.rc1163301889@nixpkgs.nixlore.dev>
In-Reply-To: <221652.patch.6d777202f4e4@nixpkgs.nixlore.dev>
References: <221652@nixpkgs.nixlore.dev> <221652.patch.6d777202f4e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221652#discussion_r1163301889
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/triton/bin.nix b/pkgs/development/python-modules/triton/bin.nix
> @@ -0,0 +1,65 @@
> [...]
> +      "$out/${python.sitePackages}/triton/_C/libtriton.so"
> +  '';
> +
> +  meta = with lib; {
> +    description = "A language and compiler for custom Deep Learning operations";
> +    homepage = "https://github.com/openai/triton/";
> +    changelog = "https://github.com/openai/triton/releases/tag/v${version}";
> +    license = licenses.mit;

Technically, it includes a copy of NVIDIA's `ptxas`
