From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ansible: prune old versions; restructure
Date: Sun, 10 Apr 2022 23:23:19 +0000
Message-ID: <166447.rc846863362@nixpkgs.nixlore.dev>
In-Reply-To: <166447.rc846840320@nixpkgs.nixlore.dev>
References: <166447@nixpkgs.nixlore.dev> <166447.rc846840320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166447#discussion_r846863362
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/ansible/default.nix b/pkgs/tools/admin/ansible/default.nix
> @@ -5,20 +5,7 @@ rec {
> [...]
> -
> -  ansible_2_10 = python3Packages.toPythonApplication python3Packages.ansible-base;
> -
> -  # End of support 2021/10/02, End of life 2021/12/31
> -  ansible_2_9 = python3Packages.toPythonApplication python3Packages.ansible;
> -
> -  ansible_2_8 = throw "Ansible 2.8 went end of life on 2021/01/03 and has subsequently been dropped";
> +  ansible_2_11 = throw "Ansible 2.11 goes end of life in 2022/11 and can't be supported throughout the 22.05 release cycle";

Yeah, I think this whole file is a bit weird. Will update this in a bit.
