From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Ansible 2.10
Date: Thu, 13 May 2021 18:09:03 +0000
Message-ID: <122670.rc632003703@nixpkgs.nixlore.dev>
In-Reply-To: <122670.patch.8e67cf53e57e@nixpkgs.nixlore.dev>
References: <122670@nixpkgs.nixlore.dev> <122670.patch.8e67cf53e57e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122670#discussion_r632003703
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible/collections.nix b/pkgs/development/python-modules/ansible/collections.nix
> @@ -0,0 +1,76 @@
> [...]
> +    # ansible_collections/junipernetworks/junos/requirements.txt
> +    jxmlease
> +    ncclient
> +    paramiko
> +    scp
> +    xmltodict
> +  ] ++ lib.optionals (withNetbox) [
> +    # ansible_collections/netbox/netbox/pyproject.toml

Added this missing comment, nothing else.
