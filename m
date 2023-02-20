From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Systemd optional deps
Date: Mon, 20 Feb 2023 21:32:31 +0000
Message-ID: <217249.rc1112335125@nixpkgs.nixlore.dev>
In-Reply-To: <217249.rc1112332219@nixpkgs.nixlore.dev>
References: <217249@nixpkgs.nixlore.dev> <217249.rc1112332219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217249#discussion_r1112335125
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

Note we want to enable idn2 again for `systemdStage1Network`.
