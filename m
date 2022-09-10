From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: Fix systemd-{cryptenroll,cryptsetup} TPM2 and FIDO2 support (attempt #3)
Date: Sat, 10 Sep 2022 12:15:48 +0000
Message-ID: <189676.rc967643192@nixpkgs.nixlore.dev>
In-Reply-To: <189676.patch.f42cdfe227d9@nixpkgs.nixlore.dev>
References: <189676@nixpkgs.nixlore.dev> <189676.patch.f42cdfe227d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189676#discussion_r967643192
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cryptsetup/relative-token-path.patch b/pkgs/os-specific/linux/cryptsetup/relative-token-path.patch
> @@ -0,0 +1,50 @@
> [...]
> +  mode.
> +- cryptsetup running as root could lead to a malicious token handler
> +  being loaded through LD_LIBRARY_PATH. However, fixing the path
> +  doesn't prevent the same malicious .so being loaded through LD_PRELOAD.
> +
> +[1] https://gitlab.com/cryptsetup/cryptsetup/-/commit/5b9e98f94178d3cd179d9f6e2a0a68c7d9eb6507
> +[2] https://github.com/NixOS/nixpkgs/issues/167994#issuecomment-1094249369
> +[3] https://gitlab.com/cryptsetup/cryptsetup/-/issues/733

Thanks for writing this up :heart:
