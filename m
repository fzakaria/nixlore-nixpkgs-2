From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/s3fs-fuse: init
Date: Mon, 23 Oct 2023 16:48:14 +0000
Message-ID: <194034.rc1368975082@nixpkgs.nixlore.dev>
In-Reply-To: <194034.patch.add472cb4e9f@nixpkgs.nixlore.dev>
References: <194034@nixpkgs.nixlore.dev> <194034.patch.add472cb4e9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194034#discussion_r1368975082
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -791,6 +791,8 @@
>    ./services/network-filesystems/orangefs/client.nix
>    ./services/network-filesystems/orangefs/server.nix
>    ./services/network-filesystems/rsyncd.nix
> +  ./services/network-filesystems/s3fs-fuse.nix
> +  ./services/network-filesystems/samba.nix
>    ./services/network-filesystems/samba-wsdd.nix
>    ./services/network-filesystems/samba.nix

```suggestion
  ./services/network-filesystems/samba-wsdd.nix
  ./services/network-filesystems/samba.nix
```
You accidentlly added the samba.nix file a second time
