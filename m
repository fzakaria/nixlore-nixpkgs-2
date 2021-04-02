From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Ansible updates
Date: Fri, 02 Apr 2021 13:15:20 +0000
Message-ID: <118290.rc606231925@nixpkgs.nixlore.dev>
In-Reply-To: <118290.patch.22662001c0be@nixpkgs.nixlore.dev>
References: <118290@nixpkgs.nixlore.dev> <118290.patch.22662001c0be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118290#discussion_r606231925
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/ansible/default.nix b/pkgs/tools/admin/ansible/default.nix
> @@ -7,14 +7,14 @@ rec {
>    # for now.
>    ansible_2_10 = python3Packages.toPythonApplication (python3Packages.ansible.overridePythonAttrs (old: rec {
>      pname = "ansible";
> -    version = "2.10.0";
> +    version = "2.10.7";
>  
>      # TODO: migrate to fetchurl, when release becomes available on releases.ansible.com

>  ansible and ansible-base versions >=2.10 (and their tarballs) can be found on PyPI: 

https://releases.ansible.com/
