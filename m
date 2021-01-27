From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.oci-seccomp-bpf-hook: 1.2.0 -> 1.2.1
Date: Wed, 27 Jan 2021 14:32:35 +0000
Message-ID: <110931.rc565354859@nixpkgs.nixlore.dev>
In-Reply-To: <110931.patch.057a240b0b2f@nixpkgs.nixlore.dev>
References: <110931@nixpkgs.nixlore.dev> <110931.patch.057a240b0b2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110931#discussion_r565354859
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/oci-seccomp-bpf-hook/default.nix b/pkgs/os-specific/linux/oci-seccomp-bpf-hook/default.nix
> @@ -10,15 +10,14 @@
> [...]
>      owner = "containers";
>      repo = "oci-seccomp-bpf-hook";
>      rev = "v${version}";
> -    sha256 = "143x4daixzhhhpli1l14r7dr7dn3q42w8dddr16jzhhwighsirqw";
> +    sha256 = "0zbrpv6j4gd4l36zl2dljazdm85qlqwchf0xvmnaywcj8c8b49xw";
>    };
>    vendorSha256 = null;
> -  doCheck = false;

Removing this doesn't run the tests as the default `{build,install}Phase` is overridden, would need to run `make check` or similar in `checkPhase`.
