From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libxcrypt: Documentation & Warnings
Date: Wed, 12 Oct 2022 00:58:06 +0000
Message-ID: <195497.rc992889053@nixpkgs.nixlore.dev>
In-Reply-To: <195497.rc992808483@nixpkgs.nixlore.dev>
References: <195497@nixpkgs.nixlore.dev> <195497.rc992808483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195497#discussion_r992889053
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -35,7 +35,7 @@ let
>    '';
>  
>    hashedPasswordDescription = ''
> -    To generate a hashed password run `mkpasswd -m sha-512`.
> +    To generate a hashed password run `mkpasswd -m yescrypt`.

No strong opinion as mentioned in the old PR. We can drop the `-m` parameter completely if that's what everyone prefers.
