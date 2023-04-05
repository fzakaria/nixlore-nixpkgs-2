From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] xmrig-cuda: init at 6.17.0; add CUDA options to xmrig
Date: Wed, 05 Apr 2023 19:26:13 +0000
Message-ID: <224848.rc1158927689@nixpkgs.nixlore.dev>
In-Reply-To: <224848.patch.6b7ccec01cd0@nixpkgs.nixlore.dev>
References: <224848@nixpkgs.nixlore.dev> <224848.patch.6b7ccec01cd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224848#discussion_r1158927689
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xmrig/xmrig-cuda.nix b/pkgs/applications/misc/xmrig/xmrig-cuda.nix
> @@ -0,0 +1,46 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "xmrig";
> +    repo = "xmrig-cuda";
> +    rev = "v${version}";
> +    sha256 = "sha256-vRVLmMgCG42btm0jcteZiftchjRZotBgT98znQV0I+k=";
> +  };
> +
> +  nativeBuildInputs = [ cmake autoAddOpenGLRunpathHook ];

This will probably need `cuda_nvcc`
