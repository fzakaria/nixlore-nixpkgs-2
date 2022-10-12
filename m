From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libxcrypt: Documentation & Warnings
Date: Wed, 12 Oct 2022 01:06:44 +0000
Message-ID: <195497.rc992892168@nixpkgs.nixlore.dev>
In-Reply-To: <195497.rc992808483@nixpkgs.nixlore.dev>
References: <195497@nixpkgs.nixlore.dev> <195497.rc992808483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195497#discussion_r992892168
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

I think we can assume that the default, if changed, will be changed for a good reason; so I vote for dropping it. Of course open to other's opinions, so let's see what they have to say on the matter.
