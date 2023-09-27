From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs-replicate: bump version 3.1.0
Date: Wed, 27 Sep 2023 23:37:33 +0000
Message-ID: <250845.rc1339339890@nixpkgs.nixlore.dev>
In-Reply-To: <250845.patch.b3730275397c@nixpkgs.nixlore.dev>
References: <250845@nixpkgs.nixlore.dev> <250845.patch.b3730275397c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250845#discussion_r1339339890
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/zfs-replicate/default.nix b/pkgs/tools/backup/zfs-replicate/default.nix
> @@ -1,22 +1,28 @@
> [...]
> +, lib
> +, stringcase
>  }:
>  
>  buildPythonApplication rec {
>    pname = "zfs-replicate";
> -  version = "1.2.3";
> +  version = "3.1.0";

```suggestion
  version = "3.1.4";
```

Remember to reword the git message and pull title
