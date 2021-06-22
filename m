From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ansible: 2.11.1 -> 2.11.2; 2.10.10 ->2.10.11; 2.9.22 -> 2.9.23
Date: Tue, 22 Jun 2021 16:04:17 +0000
Message-ID: <127793.rc656369077@nixpkgs.nixlore.dev>
In-Reply-To: <127793.rc656325514@nixpkgs.nixlore.dev>
References: <127793@nixpkgs.nixlore.dev> <127793.rc656325514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127793#discussion_r656369077
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -441,8 +441,6 @@ in {
>  
>    ansible-base = callPackage ../development/python-modules/ansible/base.nix { };
>  
> -  ansible-collections = callPackage ../development/python-modules/ansible/collections.nix { };

No, ansible should be its only consumer.

FWIW: they are `ansible.collections` and `ansible_2_10.collections` now, but that is only for convenience when updating them.
