From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs-replicate: bump version 3.1.0
Date: Tue, 26 Sep 2023 07:04:18 +0000
Message-ID: <250845.rc1336718915@nixpkgs.nixlore.dev>
In-Reply-To: <250845.patch.b3730275397c@nixpkgs.nixlore.dev>
References: <250845@nixpkgs.nixlore.dev> <250845.patch.b3730275397c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250845#discussion_r1336718915
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/zfs-replicate/default.nix b/pkgs/tools/backup/zfs-replicate/default.nix
> @@ -1,19 +1,23 @@
> [...]
>    pname = "zfs-replicate";
> -  version = "1.2.3";
> +  version = "3.1.0";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "b2cb9d4670a6e12d14a446c10d857862e91af6e4526f607e08b41bde89953bb8";
> +    sha256 = "24816c3e92ea9abc03e1ce281b5fcce4dfb5534092096e3e2c57a0d585ec4d67";

Please use the new hash format, `hash = "sha256-xxxx";`
