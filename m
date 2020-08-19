From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oci-seccomp-bpf-hook: new at 1.2.0
Date: Wed, 19 Aug 2020 07:01:37 +0000
Message-ID: <95662.rc472781476@nixpkgs.nixlore.dev>
In-Reply-To: <95662.rc472567719@nixpkgs.nixlore.dev>
References: <95662@nixpkgs.nixlore.dev> <95662.rc472567719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95662#discussion_r472781476
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/oci-seccomp-bpf-hook/default.nix b/pkgs/applications/virtualization/oci-seccomp-bpf-hook/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  ];
> +
> +  buildPhase = ''
> +    make
> +  '';
> +
> +  postBuild = ''
> +    sed -i "s;HOOK_BIN_DIR;$out/bin;g" oci-seccomp-bpf-hook.json

Fixed :+1:
