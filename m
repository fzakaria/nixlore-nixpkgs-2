From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zfs/zfsUnstable: 2.1.13/2.2.0-rc5 -> 2.2.0
Date: Mon, 16 Oct 2023 12:26:47 +0000
Message-ID: <261047.rc1360579649@nixpkgs.nixlore.dev>
In-Reply-To: <261047.rc1360364604@nixpkgs.nixlore.dev>
References: <261047@nixpkgs.nixlore.dev> <261047.rc1360364604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261047#discussion_r1360579649
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/stable.nix b/pkgs/os-specific/linux/zfs/stable.nix
> @@ -16,20 +16,13 @@ callPackage ./generic.nix args {
> [...]
> -  ];
>  
>    # this package should point to the latest release.
> -  version = "2.1.13";
> +  version = "2.2.0";
>  
> -  sha256 = "tqUCn/Hf/eEmyWRQthWQdmTJK2sDspnHiiEfn9rz2Kc=";
> +  sha256 = "sha256-s1sdXSrLu6uSOmjprbUa4cFsE2Vj7JX5i75e4vRnlvg=";

Refactoring this is out of scope of this PR. Good suggestion though.
