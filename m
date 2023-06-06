From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensnitch: Add support for EPBF process monitor
Date: Tue, 06 Jun 2023 18:20:23 +0000
Message-ID: <229627.rc1220109168@nixpkgs.nixlore.dev>
In-Reply-To: <229627.patch.37d44c183a15@nixpkgs.nixlore.dev>
References: <229627@nixpkgs.nixlore.dev> <229627.patch.37d44c183a15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229627#discussion_r1220109168
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/opensnitch-ebpf/default.nix b/pkgs/os-specific/linux/opensnitch-ebpf/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +, which
> +, zlib
> +}:
> +
> +
> +stdenv.mkDerivation rec {
> +  pname = "opensnitch_ebpf";
> +  version = "1.5.2-${kernel.version}";

```suggestion
  version = "${opensnitch.version}-${kernel.version}";
```
