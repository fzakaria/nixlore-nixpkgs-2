From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libxcrypt: Documentation & Warnings
Date: Tue, 11 Oct 2022 21:52:59 +0000
Message-ID: <195497.rc992808483@nixpkgs.nixlore.dev>
In-Reply-To: <195497.patch.78155df21dbd@nixpkgs.nixlore.dev>
References: <195497@nixpkgs.nixlore.dev> <195497.patch.78155df21dbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195497#discussion_r992808483
X-GitHub-Login: winterqt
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

Why specify yescrypt explicitly over just using the default (which is yescrypt as of now), consistency or something (I mean in case the default changes)?
