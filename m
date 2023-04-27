From: "0x241F31" <0x241F31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] xmrig-cuda: init at 6.17.0; add CUDA options to xmrig
Date: Thu, 27 Apr 2023 18:08:31 +0000
Message-ID: <224848.rc1179525448@nixpkgs.nixlore.dev>
In-Reply-To: <224848.rc1158938366@nixpkgs.nixlore.dev>
References: <224848@nixpkgs.nixlore.dev> <224848.rc1158938366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224848#discussion_r1179525448
X-GitHub-Login: 0x241F31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xmrig/xmrig-cuda.nix b/pkgs/applications/misc/xmrig/xmrig-cuda.nix
> @@ -0,0 +1,46 @@
> [...]
> +    "-DCUDA_NVRTC_LIB=${cudatoolkit}/lib/libnvrtc.so" # or from cuda_nvrtc?
> +    "-DCUDA_ARCH=${builtins.toString cudaArch}"
> +  ];
> +
> +  installPhase = ''
> +    install -Dm644 libxmrig-cuda.so $out/lib/libxmrig-cuda.so
> +  '';
> +}

done
