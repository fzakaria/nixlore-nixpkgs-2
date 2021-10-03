From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgpu: init at 0.10.0
Date: Sun, 03 Oct 2021 22:39:37 +0000
Message-ID: <140419.rc720918064@nixpkgs.nixlore.dev>
In-Reply-To: <140419.patch.e6bdd9690ced@nixpkgs.nixlore.dev>
References: <140419@nixpkgs.nixlore.dev> <140419.patch.e6bdd9690ced@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140419#discussion_r720918064
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/wgpu/default.nix b/pkgs/tools/graphics/wgpu/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ vulkan-loader ]}
> +  '';
> +
> +  meta = with lib; {
> +    description = "Safe and portable GPU abstraction in Rust, implementing WebGPU API.";
> +    homepage = "https://wgpu.rs/";
> +    license = with licenses; [ asl20 /* or */ mit ];
> +    maintainers = with maintainers; [ erictapen ];

or change the package name to wgpu-info
```suggestion
    maintainers = with maintainers; [ erictapen ];
    mainProgram = "wgpu-info";
```
