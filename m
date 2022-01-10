From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensbi: init at 1.0
Date: Mon, 10 Jan 2022 14:59:19 +0000
Message-ID: <154241.rc781267024@nixpkgs.nixlore.dev>
In-Reply-To: <154241.patch.5d48d8158662@nixpkgs.nixlore.dev>
References: <154241@nixpkgs.nixlore.dev> <154241.patch.5d48d8158662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154241#discussion_r781267024
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/opensbi/default.nix b/pkgs/misc/opensbi/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
> +    "PLATFORM=${platform}"
> +    "I=$(out)"
> +  ];
> +
> +  meta = with lib; {
> +    description = "RISC-V Open Source Supervisor Binary Interface";
> +    homepage = "https://github.com/riscv/opensbi";

`https://github.com/riscv-software-src/opensbi`
