From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: fix backticks in Markdown descriptions
Date: Sat, 21 Jan 2023 16:18:44 +0000
Message-ID: <211911.rc1083306968@nixpkgs.nixlore.dev>
In-Reply-To: <211911.patch.bd1640346ded@nixpkgs.nixlore.dev>
References: <211911@nixpkgs.nixlore.dev> <211911.patch.bd1640346ded@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211911#discussion_r1083306968
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/gnunet.nix b/nixos/modules/services/networking/gnunet.nix
> @@ -124,8 +124,8 @@ in
>          type = types.lines;
>          default = "";
>          description = lib.mdDoc ''
> -          Additional options that will be copied verbatim in `gnunet.conf'.
> -          See `gnunet.conf(5)' for details.
> +          Additional options that will be copied verbatim in `gnunet.conf`.
> +          See {manpage}`gnunet.conf(5)` for details.

we haven't been able to find a satisfying online source of this manpage. maybe we should link it to https://docs.gnunet.org/users/configuration.html, which seems to be the closest thing
