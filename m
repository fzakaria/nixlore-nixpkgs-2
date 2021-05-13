From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Ansible 2.10
Date: Thu, 13 May 2021 18:35:21 +0000
Message-ID: <122670.rc632019676@nixpkgs.nixlore.dev>
In-Reply-To: <122670.rc631987891@nixpkgs.nixlore.dev>
References: <122670@nixpkgs.nixlore.dev> <122670.rc631987891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122670#discussion_r632019676
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible/collections.nix b/pkgs/development/python-modules/ansible/collections.nix
> @@ -0,0 +1,75 @@
> [...]
> +    paramiko
> +    scp
> +    xmltodict
> +  ] ++ lib.optionals (withNetbox) [
> +    pynetbox
> +  ]);
> +
> +  dontStrip = true;

Applied.
