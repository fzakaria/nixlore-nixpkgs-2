From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: 15.2.10 -> 16.2.1
Date: Thu, 22 Apr 2021 11:19:16 +0000
Message-ID: <120071.rc618310660@nixpkgs.nixlore.dev>
In-Reply-To: <120071.rc618253200@nixpkgs.nixlore.dev>
References: <120071@nixpkgs.nixlore.dev> <120071.rc618253200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120071#discussion_r618310660
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3313,7 +3313,8 @@ in
>  
>    libceph = ceph.lib;
>    inherit (callPackages ../tools/filesystems/ceph {
> -    boost = boost172.override { enablePython = true; python = python38; };
> +    boost = boost175.override { enablePython = true; python = python3; };

@nagy incorporated both your suggestions just now, i.e. removed `fetchpatch` and changed to `boost17x`.
