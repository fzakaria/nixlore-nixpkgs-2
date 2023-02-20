From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Systemd optional deps
Date: Mon, 20 Feb 2023 21:27:12 +0000
Message-ID: <217249.rc1112332219@nixpkgs.nixlore.dev>
In-Reply-To: <217249.patch.3be2b599651b@nixpkgs.nixlore.dev>
References: <217249@nixpkgs.nixlore.dev> <217249.patch.3be2b599651b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217249#discussion_r1112332219
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -82,6 +82,7 @@
>  , bpftools
>  , libbpf
>  
> +, withAcl ? true

Can you update the `systemdMinimal` definition (in `pkgs/top-level/all-packages.nix`) to also set these two new options to false if possible?
