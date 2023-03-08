From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: 16.2.10 -> 17.2.5
Date: Wed, 08 Mar 2023 03:45:49 +0000
Message-ID: <219493.rc1128944930@nixpkgs.nixlore.dev>
In-Reply-To: <219493.patch.deb1d7ac1ed8@nixpkgs.nixlore.dev>
References: <219493@nixpkgs.nixlore.dev> <219493.patch.deb1d7ac1ed8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219493#discussion_r1128944930
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -22,9 +22,12 @@
>  , graphviz
>  , fmt
>  , python39

Should use python310 ideally, which is the default python version for NixOS 23.05.
