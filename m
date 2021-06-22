From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ansible: 2.11.1 -> 2.11.2; 2.10.10 ->2.10.11; 2.9.22 -> 2.9.23
Date: Tue, 22 Jun 2021 15:18:08 +0000
Message-ID: <127793.rc656325514@nixpkgs.nixlore.dev>
In-Reply-To: <127793.patch.ca618d640163@nixpkgs.nixlore.dev>
References: <127793@nixpkgs.nixlore.dev> <127793.patch.ca618d640163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127793#discussion_r656325514
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -441,8 +441,6 @@ in {
>  
>    ansible-base = callPackage ../development/python-modules/ansible/base.nix { };
>  
> -  ansible-collections = callPackage ../development/python-modules/ansible/collections.nix { };

Do we need an alias for this?
