From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Ansible 2.10
Date: Thu, 13 May 2021 18:30:35 +0000
Message-ID: <122670.rc632016886@nixpkgs.nixlore.dev>
In-Reply-To: <122670.rc631987891@nixpkgs.nixlore.dev>
References: <122670@nixpkgs.nixlore.dev> <122670.rc631987891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122670#discussion_r632016886
X-GitHub-Login: jonringer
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

oh, do you mind adding that as a comment? otherwise someone might try removing it
