From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xdp-tools: init at 1.2.5
Date: Sun, 04 Sep 2022 18:28:49 +0000
Message-ID: <185559.rc962352030@nixpkgs.nixlore.dev>
In-Reply-To: <185559.rc942291511@nixpkgs.nixlore.dev>
References: <185559@nixpkgs.nixlore.dev> <185559.rc942291511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185559#discussion_r962352030
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/xdp-tools/default.nix b/pkgs/tools/networking/xdp-tools/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    wireshark-cli
> +  ];
> +
> +  BPF_CFLAGS = "-fno-stack-protector -Wno-error=unused-command-line-argument";
> +  PRODUCTION = 1;
> +  DYNAMIC_LIBXDP = 1;
> +  FORCE_SYSTEM_LIBBPF = 1;
> +  FORCE_EMACS = 1;

Done.
