From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ansible: 2.11.1 -> 2.11.2; 2.10.10 ->2.10.11; 2.9.22 -> 2.9.23
Date: Tue, 22 Jun 2021 15:17:44 +0000
Message-ID: <127793.rc656325160@nixpkgs.nixlore.dev>
In-Reply-To: <127793.patch.ca618d640163@nixpkgs.nixlore.dev>
References: <127793@nixpkgs.nixlore.dev> <127793.patch.ca618d640163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127793#discussion_r656325160
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible/collections.nix b/pkgs/development/python-modules/ansible/collections.nix
> @@ -14,21 +14,23 @@
>  , xmltodict
>  , withJunos ? false
>  , withNetbox ? false
> +
> +, version ? null
> +, sha256 ? null

I don't think we want the ``? null`` here. If the values are not supplied it should error.
