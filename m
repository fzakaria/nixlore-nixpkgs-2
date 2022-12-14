From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.awkward: 1.10.2 -> 2.0.0
Date: Wed, 14 Dec 2022 21:37:52 +0000
Message-ID: <205965.rc1048995456@nixpkgs.nixlore.dev>
In-Reply-To: <205965.patch.e62f497a2f8c@nixpkgs.nixlore.dev>
References: <205965@nixpkgs.nixlore.dev> <205965.patch.e62f497a2f8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205965#discussion_r1048995456
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -217,6 +218,7 @@ mapAliases ({
>    tvnamer = throw "tvnamer was moved to pkgs.tvnamer"; # added 2021-07-05
>    types-cryptography = throw "types-cryptography has been removed because it is obsolete since cryptography version 3.4.4."; # added 2022-05-30
>    types-paramiko = throw "types-paramiko has been removed because it was unused."; # added 2022-05-30
> +  uproot3 = throw "uproot3 has been removed, use uproot instead"; # added 2022-12-13

uproot3-methods is missing
