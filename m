From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: 16.2.10 -> 17.2.5
Date: Fri, 24 Mar 2023 22:48:01 +0000
Message-ID: <219493.rc1148125384@nixpkgs.nixlore.dev>
In-Reply-To: <219493.rc1147615838@nixpkgs.nixlore.dev>
References: <219493@nixpkgs.nixlore.dev> <219493.rc1147615838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219493#discussion_r1148125384
X-GitHub-Login: mweinelt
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

Out of scope for this upgrade. I'm not the maintainer, I'm merely making sure we have a supported ceph version in the upcoming release.
