From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests.cuda.cuda-{,library-}sample_*: Init at supported CUDA toolkit versions
Date: Fri, 12 Mar 2021 00:56:44 +0000
Message-ID: <115994.rc592836167@nixpkgs.nixlore.dev>
In-Reply-To: <115994.patch.23f815f12c6c@nixpkgs.nixlore.dev>
References: <115994@nixpkgs.nixlore.dev> <115994.patch.23f815f12c6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115994#discussion_r592836167
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/cuda/cuda-samples/generic.nix b/pkgs/test/cuda/cuda-samples/generic.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +    install -Dm755 -t $out/bin bin/${stdenv.hostPlatform.parsed.cpu.name}/${stdenv.hostPlatform.parsed.kernel.name}/release/*
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Samples for CUDA Developers which demonstrates features in CUDA Toolkit.";

```suggestion
    description = "Samples for CUDA Developers which demonstrates features in CUDA Toolkit";
```
