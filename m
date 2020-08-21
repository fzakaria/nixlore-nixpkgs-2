From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oci-seccomp-bpf-hook: new at 1.2.0
Date: Fri, 21 Aug 2020 07:51:25 +0000
Message-ID: <95662.rc474487832@nixpkgs.nixlore.dev>
In-Reply-To: <95662.patch.b59e7c06c88d@nixpkgs.nixlore.dev>
References: <95662@nixpkgs.nixlore.dev> <95662.patch.b59e7c06c88d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95662#discussion_r474487832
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

@zowoq is this enough to exclude the architecture? :innocent:
