From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: 16.2.10 -> 17.2.5
Date: Fri, 24 Mar 2023 13:56:56 +0000
Message-ID: <219493.rc1147615838@nixpkgs.nixlore.dev>
In-Reply-To: <219493.patch.deb1d7ac1ed8@nixpkgs.nixlore.dev>
References: <219493@nixpkgs.nixlore.dev> <219493.patch.deb1d7ac1ed8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219493#discussion_r1147615838
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -1,44 +1,82 @@
> [...]
> +, udev
> +, keyutils
> +, rdma-core
> +, rabbitmq-c
> +, libaio ? null
> +, libxfs ? null
> +, liburing ? null
> +, zfs ? null

Disabling dependecies by overwriting them with null is an anti pattern
