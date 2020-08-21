From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oci-seccomp-bpf-hook: new at 1.2.0
Date: Fri, 21 Aug 2020 08:03:17 +0000
Message-ID: <95662.rc474498039@nixpkgs.nixlore.dev>
In-Reply-To: <95662.rc474487832@nixpkgs.nixlore.dev>
References: <95662@nixpkgs.nixlore.dev> <95662.rc474487832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95662#discussion_r474498039
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/oci-seccomp-bpf-hook/default.nix b/pkgs/applications/virtualization/oci-seccomp-bpf-hook/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "containers";
> +    repo = "oci-seccomp-bpf-hook";
> +    rev = "v${version}";
> +    sha256 = "143x4daixzhhhpli1l14r7dr7dn3q42w8dddr16jzhhwighsirqw";
> +  };
> +  vendorSha256 = null;
> +  badPlatforms = [ "aarch64-linux" ];

Hah, thank you for the hint! This one was new to me :)
