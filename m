From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aesmd: allow to customize quote provider library, init sgx-azure-dcap-client at 1.11.2
Date: Sat, 03 Dec 2022 09:22:40 +0000
Message-ID: <203449.rc1038754183@nixpkgs.nixlore.dev>
In-Reply-To: <203449.rc1035667253@nixpkgs.nixlore.dev>
References: <203449@nixpkgs.nixlore.dev> <203449.rc1035667253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203449#discussion_r1038754183
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgx/azure-dcap-client/default.nix b/pkgs/os-specific/linux/sgx/azure-dcap-client/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +      hash = "sha256-NCDH3uhSlRRx0DDA/MKhWlUnA1rJ94O4DLuzqmnfr0I=";
> +    })
> +    (fetchurl {
> +      url = "https://raw.githubusercontent.com/intel/linux-sgx/1ccf25b64abd1c2eff05ead9d14b410b3c9ae7be/common/inc/sgx_key.h";
> +      hash = "sha256-3ApIE2QevE8MeU0y5UGvwaKD9OOJ3H9c5ibxsBSr49g=";
> +    })
> +    (fetchurl {
> +      url = "https://raw.githubusercontent.com/intel/linux-sgx/1ccf25b64abd1c2eff05ead9d14b410b3c9ae7be/common/inc/sgx_attributes.h";

See latest push. I’m not sure if that’s really much of an improvement overall.
