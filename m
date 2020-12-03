From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add Symbiflow + prjxray for OSS Xilinx FPGA development
Date: Thu, 03 Dec 2020 08:12:14 +0000
Message-ID: <105709.rc534882309@nixpkgs.nixlore.dev>
In-Reply-To: <105709.patch.ddeec821fb18@nixpkgs.nixlore.dev>
References: <105709@nixpkgs.nixlore.dev> <105709.patch.ddeec821fb18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105709#discussion_r534882309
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

Maybe add a comment why this is required.
