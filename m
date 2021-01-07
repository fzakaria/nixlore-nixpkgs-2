From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: 2.0.0 -> 2.0.1
Date: Thu, 07 Jan 2021 09:59:11 +0000
Message-ID: <108646.rc553225750@nixpkgs.nixlore.dev>
In-Reply-To: <108646.rc553224905@nixpkgs.nixlore.dev>
References: <108646@nixpkgs.nixlore.dev> <108646.rc553224905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108646#discussion_r553225750
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -190,22 +185,13 @@ in {
> [...]
> -    version = "2.0.0";
> -
> -    sha256 = "1kriz6pg8wj98izvjc60wp23lgcp4k3mzhpkgj74np73rzgy6v8r";
> -
> -    extraPatches = [ linux-rt-patch ];
> -  };
> +  # this package should point to a version / git revision compatible with the latest kernel release
> +  zfsUnstable = zfsStable;

You could just copy pasta the structure of stable above.
