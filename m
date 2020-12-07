From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add Symbiflow + prjxray for OSS Xilinx FPGA development
Date: Mon, 07 Dec 2020 21:32:21 +0000
Message-ID: <105709.rc537847992@nixpkgs.nixlore.dev>
In-Reply-To: <105709.rc534882309@nixpkgs.nixlore.dev>
References: <105709@nixpkgs.nixlore.dev> <105709.rc534882309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105709#discussion_r537847992
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xc-fasm/default.nix b/pkgs/development/python-modules/xc-fasm/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    simplejson
> +    intervaltree
> +    python-prjxray
> +    symbiflow-fasm
> +    textx
> +  ];
> +
> +  pipInstallFlags = [ "--no-deps" ];

Yes.
