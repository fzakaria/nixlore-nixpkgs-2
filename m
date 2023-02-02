From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: 9.1p1 -> 9.2p1
Date: Thu, 02 Feb 2023 15:45:58 +0000
Message-ID: <214196.rc1094710357@nixpkgs.nixlore.dev>
In-Reply-To: <214196@nixpkgs.nixlore.dev>
References: <214196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214196#discussion_r1094710357
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
> @@ -310,6 +310,8 @@ in
>            XAuthLocation ${pkgs.xorg.xauth}/bin/xauth
>          ''}
>  
> +        EnableEscapeCommandline yes
> +

This change needs to be in its own commit, and ideally it would be exposed as an option.

Though delaying the second matter is fine by me.
